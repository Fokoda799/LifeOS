import {
  CanActivate,
  ExecutionContext,
  Controller,
  Get,
  Module,
  Post,
  UnauthorizedException,
  type INestApplication,
} from '@nestjs/common';
import { APP_GUARD } from '@nestjs/core';
import type { NestExpressApplication } from '@nestjs/platform-express';
import { Test } from '@nestjs/testing';
import { Throttle } from '@nestjs/throttler';
import request from 'supertest';
import { applySecurity } from './security';
import { ThrottleModule, strictLimit } from './throttle.module';
import { AllExceptionsFilter } from './all-exceptions.filter';

@Controller()
class DemoController {
  @Post('api/v1/echo')
  echo() {
    return { ok: true };
  }

  @Post('api/v1/money/backup/restore')
  restore() {
    return { ok: true };
  }

  @Throttle(strictLimit(3))
  @Post('api/v1/login')
  login() {
    return { ok: true };
  }

  @Throttle(strictLimit(2))
  @Post('api/v1/proxied')
  proxied() {
    return { ok: true };
  }

  // Like every route behind the auth guard, which rejects these requests.
  @Throttle(strictLimit(3))
  @Get('api/v1/private')
  private() {
    return { ok: true };
  }
}

class DenyAll implements CanActivate {
  canActivate(context: ExecutionContext): boolean {
    const { path } = context.switchToHttp().getRequest<{ path: string }>();
    if (path.endsWith('/private')) throw new UnauthorizedException();
    return true;
  }
}

// Stands in for AuthModule: a global guard that rejects the private route.
@Module({ providers: [{ provide: APP_GUARD, useClass: DenyAll }] })
class FakeAuthModule {}

// Same import order as AppModule: throttling first.
@Module({
  imports: [ThrottleModule, FakeAuthModule],
  controllers: [DemoController],
})
class DemoModule {}

// A body of roughly this many megabytes, as JSON.
const body = (mb: number) => ({ data: 'x'.repeat(mb * 1024 * 1024) });

describe('security', () => {
  let app: INestApplication;
  let server: Parameters<typeof request>[0];

  beforeAll(async () => {
    const moduleRef = await Test.createTestingModule({
      imports: [DemoModule],
    }).compile();
    const nest = moduleRef.createNestApplication<NestExpressApplication>({
      bodyParser: false,
    });
    applySecurity(nest, { isProd: true, trustProxy: false });
    nest.useGlobalFilters(new AllExceptionsFilter());
    await nest.init();
    app = nest;
    server = nest.getHttpServer();
  });

  afterAll(async () => {
    await app.close();
  });

  it('sets security headers and hides the framework', async () => {
    const res = await request(server).post('/api/v1/echo').send({});
    expect(res.headers['x-content-type-options']).toBe('nosniff');
    expect(res.headers['x-frame-options']).toBeDefined();
    expect(res.headers['content-security-policy']).toContain(
      "default-src 'self'",
    );
    expect(res.headers['x-powered-by']).toBeUndefined();
  });

  it('rejects a body over 1 MB with a JSON 413', async () => {
    const res = await request(server).post('/api/v1/echo').send(body(2));
    expect(res.status).toBe(413);
    expect(res.body).toMatchObject({
      statusCode: 413,
      error: 'Payload Too Large',
      path: '/api/v1/echo',
    });
  });

  it('allows a large body only on the backup restore route', async () => {
    const ok = await request(server)
      .post('/api/v1/money/backup/restore')
      .send(body(3));
    expect(ok.status).toBe(201);

    const tooBig = await request(server)
      .post('/api/v1/money/backup/restore')
      .send(body(26));
    expect(tooBig.status).toBe(413);
  });

  it('answers malformed JSON with a JSON 400', async () => {
    const res = await request(server)
      .post('/api/v1/echo')
      .set('content-type', 'application/json')
      .send('{"broken":');
    expect(res.status).toBe(400);
    expect(res.body).toMatchObject({ statusCode: 400, error: 'Bad Request' });
  });

  it('limits a strict route per IP and tells the client when to retry', async () => {
    for (let i = 0; i < 3; i++) {
      expect(
        (await request(server).post('/api/v1/login').send({})).status,
      ).toBe(201);
    }
    const res = await request(server).post('/api/v1/login').send({});
    expect(res.status).toBe(429);
    expect(res.body).toMatchObject({
      statusCode: 429,
      error: 'Too Many Requests',
    });
    expect(Number(res.headers['retry-after'])).toBeGreaterThan(0);
    // Other routes keep their own budget.
    expect((await request(server).post('/api/v1/echo').send({})).status).toBe(
      201,
    );
  });

  it('counts requests the auth guard rejects, so bad tokens cannot be tried endlessly', async () => {
    const statuses: number[] = [];
    for (let i = 0; i < 5; i++) {
      statuses.push((await request(server).get('/api/v1/private')).status);
    }
    expect(statuses).toEqual([401, 401, 401, 429, 429]);
  });

  describe('behind the web app proxy', () => {
    const SECRET = 'p'.repeat(32);
    const call = (ip: string, secret = SECRET) =>
      request(server)
        .post('/api/v1/proxied')
        .set('x-lifeos-client-ip', ip)
        .set('x-lifeos-proxy-secret', secret)
        .send({});

    beforeAll(() => {
      process.env.PROXY_SECRET = SECRET;
    });
    afterAll(() => {
      delete process.env.PROXY_SECRET;
    });

    it('gives every visitor their own limit, not one shared by the proxy', async () => {
      expect((await call('41.1.1.1')).status).toBe(201);
      expect((await call('41.1.1.1')).status).toBe(201);
      expect((await call('41.1.1.1')).status).toBe(429);
      // A different visitor through the same proxy is unaffected.
      const other = await call('41.2.2.2');
      expect(other.status).toBe(201);
      expect(other.headers['x-ratelimit-source']).toBe('forwarded');
    });

    it('does not let a caller without the secret pick its own bucket', async () => {
      const statuses: number[] = [];
      for (const ip of ['9.0.0.1', '9.0.0.2', '9.0.0.3']) {
        const res = await call(ip, 'w'.repeat(32));
        statuses.push(res.status);
        expect(res.headers['x-ratelimit-source']).toBe('socket');
      }
      // Rotating the claimed IP changes nothing: they all share the real connection's limit.
      expect(statuses).toEqual([201, 201, 429]);
    });
  });
});
