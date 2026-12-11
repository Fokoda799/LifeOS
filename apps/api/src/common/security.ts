import type { NestExpressApplication } from '@nestjs/platform-express';
import type { ApiError } from '@lifeos/shared';
import { json } from 'express';
import type { NextFunction, Request, Response } from 'express';
import helmet from 'helmet';

/** Every JSON body is capped at this, unless a route below says otherwise. */
export const DEFAULT_JSON_LIMIT = '1mb';
/** A full backup is one request (see MAX_BACKUP_ROWS), so only this route may be large. */
export const BACKUP_JSON_LIMIT = '25mb';
export const BACKUP_RESTORE_PATH = '/api/v1/money/backup/restore';

type BodyError = { type?: string };

function jsonError(
  req: Request,
  res: Response,
  statusCode: number,
  error: string,
  message: string,
) {
  const payload: ApiError = {
    statusCode,
    error,
    message,
    path: req.path,
    timestamp: new Date().toISOString(),
  };
  res.status(statusCode).json(payload);
}

/**
 * Security headers and request size limits. Call it right after creating the app, which must be
 * created with `bodyParser: false`, so the parsers here are the only ones.
 */
export function applySecurity(
  app: NestExpressApplication,
  options: { isProd: boolean; trustProxy: boolean },
) {
  // Behind a reverse proxy the client IP (used by rate limiting) is in X-Forwarded-For.
  if (options.trustProxy) app.set('trust proxy', 1);

  app.use(
    helmet({
      // The dev-only Swagger page needs inline scripts. The API serves JSON, so production
      // keeps helmet's strict default policy.
      contentSecurityPolicy: options.isProd ? undefined : false,
    }),
  );

  // The first parser to see a request wins, so the larger limit goes first and only matches
  // the restore route.
  app.use(BACKUP_RESTORE_PATH, json({ limit: BACKUP_JSON_LIMIT }));
  app.use(json({ limit: DEFAULT_JSON_LIMIT }));

  // Parser errors never reach Nest's exception filter, so answer in the same shape here.
  app.use((err: BodyError, req: Request, res: Response, next: NextFunction) => {
    if (err?.type === 'entity.too.large') {
      return jsonError(
        req,
        res,
        413,
        'Payload Too Large',
        'The request body is too large',
      );
    }
    if (err?.type === 'entity.parse.failed') {
      return jsonError(
        req,
        res,
        400,
        'Bad Request',
        'The body is not valid JSON',
      );
    }
    next(err);
  });
}
