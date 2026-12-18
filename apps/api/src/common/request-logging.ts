import { randomUUID } from 'node:crypto';
import type { LoggerService } from '@nestjs/common';
import type { NextFunction, Request, Response } from 'express';
import { requestContext } from './request-context';

export const REQUEST_ID_HEADER = 'x-request-id';
const VALID_ID = /^[\w.-]{8,64}$/;
/** Probes run every few seconds and would drown out the real traffic. */
const QUIET_PATHS = new Set(['/api/v1/health']);

type WithUser = Request & { user?: { id?: string } };

/**
 * Gives every request an id (the caller's X-Request-Id when it looks sane, else a new one),
 * echoes it in the response, keeps it available to every log line, and logs one line per
 * request when it finishes: method, route, status and duration. It never logs bodies, query
 * strings, cookies or headers.
 */
export function requestLogging(
  logger: LoggerService,
  options: { json: boolean },
) {
  return (req: Request, res: Response, next: NextFunction) => {
    const incoming = req.header(REQUEST_ID_HEADER);
    const requestId =
      incoming && VALID_ID.test(incoming) ? incoming : randomUUID();
    res.setHeader(REQUEST_ID_HEADER, requestId);
    const start = process.hrtime.bigint();

    res.on('finish', () => {
      if (QUIET_PATHS.has(req.path)) return;
      const durationMs =
        Math.round(Number(process.hrtime.bigint() - start) / 1e4) / 100;
      const status = res.statusCode;
      // The route pattern ("/accounts/:id") keeps ids out of the logs and the cardinality low.
      const route = req.route?.path ?? req.path;
      const level = status >= 500 ? 'error' : status >= 400 ? 'warn' : 'log';
      const line = options.json
        ? { msg: 'request', method: req.method, route, status, durationMs }
        : `${req.method} ${route} ${status} ${durationMs}ms`;
      requestContext.run(context(req, requestId), () =>
        logger[level](line, 'HTTP'),
      );
    });

    requestContext.run(context(req, requestId), next);
  };
}

function context(req: WithUser, requestId: string) {
  return {
    requestId,
    get userId() {
      return req.user?.id;
    },
  };
}
