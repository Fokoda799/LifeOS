import { EventEmitter } from 'node:events';
import type { LoggerService } from '@nestjs/common';
import type { NextFunction, Request, Response } from 'express';
import { describe, expect, it, vi } from 'vitest';
import { requestContext } from './request-context';
import { requestLogging } from './request-logging';

function run(
  options: { json: boolean },
  req: Record<string, unknown>,
  status = 200,
) {
  const logger = {
    log: vi.fn(),
    warn: vi.fn(),
    error: vi.fn(),
  } as unknown as LoggerService &
    Record<'log' | 'warn' | 'error', ReturnType<typeof vi.fn>>;
  const res = Object.assign(new EventEmitter(), {
    statusCode: status,
    setHeader: vi.fn(),
  }) as unknown as Response & { setHeader: ReturnType<typeof vi.fn> };
  let seen: string | undefined;
  const next: NextFunction = () => {
    seen = requestContext.getStore()?.requestId;
  };
  requestLogging(logger, options)(
    {
      method: 'GET',
      path: '/api/v1/x',
      header: () => undefined,
      ...req,
    } as unknown as Request,
    res,
    next,
  );
  res.emit('finish');
  return { logger, res, seen };
}

describe('requestLogging', () => {
  it('creates a request id, sends it back and exposes it downstream', () => {
    const { res, seen } = run({ json: true }, {});
    const id = res.setHeader.mock.calls[0][1] as string;
    expect(res.setHeader).toHaveBeenCalledWith('x-request-id', id);
    expect(id).toMatch(/^[0-9a-f-]{36}$/);
    expect(seen).toBe(id);
  });

  it('keeps a sane id from the caller and replaces a bad one', () => {
    const good = run({ json: true }, { header: () => 'trace-abc12345' });
    expect(good.res.setHeader).toHaveBeenCalledWith(
      'x-request-id',
      'trace-abc12345',
    );
    const bad = run({ json: true }, { header: () => 'x y\n<script>' });
    expect(bad.res.setHeader.mock.calls[0][1]).not.toContain('script');
  });

  it('logs method, route pattern, status and duration, never the query', () => {
    const { logger } = run(
      { json: true },
      {
        method: 'POST',
        path: '/api/v1/money/accounts/abc',
        route: { path: '/api/v1/money/accounts/:id' },
        originalUrl: '/api/v1/money/accounts/abc?token=secret',
      },
      201,
    );
    const [line, context] = logger.log.mock.calls[0];
    expect(context).toBe('HTTP');
    expect(line).toMatchObject({
      msg: 'request',
      method: 'POST',
      route: '/api/v1/money/accounts/:id',
      status: 201,
    });
    expect(typeof line.durationMs).toBe('number');
    expect(JSON.stringify(line)).not.toContain('secret');
  });

  it('uses warn for 4xx, error for 5xx and a plain sentence when not json', () => {
    expect(run({ json: true }, {}, 404).logger.warn).toHaveBeenCalled();
    expect(run({ json: true }, {}, 500).logger.error).toHaveBeenCalled();
    const { logger } = run({ json: false }, { method: 'GET', path: '/a' }, 200);
    expect(logger.log.mock.calls[0][0]).toMatch(/^GET \/a 200 [\d.]+ms$/);
  });

  it('stays quiet for the health probe', () => {
    const { logger } = run({ json: true }, { path: '/api/v1/health' });
    expect(logger.log).not.toHaveBeenCalled();
  });

  it('reads the user id lazily, after the auth guard has run', () => {
    const req = { path: '/p', header: () => undefined } as Partial<Request> & {
      user?: { id: string };
    };
    const logger = { log: vi.fn() } as unknown as LoggerService;
    const res = Object.assign(new EventEmitter(), {
      statusCode: 200,
      setHeader: vi.fn(),
    });
    let store: { userId?: string } | undefined;
    requestLogging(logger, { json: true })(req as Request, res as never, () => {
      store = requestContext.getStore();
    });
    expect(store?.userId).toBeUndefined();
    req.user = { id: 'u9' };
    expect(store?.userId).toBe('u9');
  });
});
