import {
  Controller,
  Get,
  Global,
  Headers,
  Injectable,
  Module,
  NotFoundException,
  Param,
  UnauthorizedException,
} from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { ApiExcludeController } from '@nestjs/swagger';
import { Public } from '../auth/public.decorator';
import type { Env } from '../config/env';
import { safeEqual } from './client-key';

export type CronJob = () => Promise<unknown>;

/**
 * Scheduled jobs, by name. A module registers its job here, and an outside scheduler
 * (Vercel Cron on a serverless host) runs it with GET /api/v1/cron/<name>. On a server that stays
 * up, the in-process @Cron decorators do the same work and this is simply unused.
 */
@Injectable()
export class CronRegistry {
  private readonly jobs = new Map<string, CronJob>();

  register(name: string, job: CronJob) {
    this.jobs.set(name, job);
  }

  get(name: string) {
    return this.jobs.get(name);
  }
}

@ApiExcludeController()
@Controller('cron')
export class CronController {
  constructor(
    private readonly registry: CronRegistry,
    private readonly config: ConfigService<Env, true>,
  ) {}

  // Public for the JWT guard, protected by CRON_SECRET: Vercel sends it as "Authorization: Bearer ...".
  @Public()
  @Get(':job')
  async run(
    @Param('job') job: string,
    @Headers('authorization') authorization?: string,
  ) {
    const secret = this.config.get('CRON_SECRET', { infer: true });
    // No secret configured means the endpoints are switched off.
    if (!secret) throw new NotFoundException();
    if (!authorization || !safeEqual(authorization, `Bearer ${secret}`)) {
      throw new UnauthorizedException();
    }
    const run = this.registry.get(job);
    if (!run) throw new NotFoundException();
    await run();
    return { job, ok: true };
  }
}

@Global()
@Module({
  providers: [CronRegistry],
  controllers: [CronController],
  exports: [CronRegistry],
})
export class CronModule {}
