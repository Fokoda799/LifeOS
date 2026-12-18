import * as Sentry from '@sentry/node';
import { requestContext } from './request-context';

const SENSITIVE_HEADERS = new Set([
  'authorization',
  'cookie',
  'set-cookie',
  'x-api-key',
]);

/**
 * Last stop before an event leaves the server. Request bodies (they hold passwords and amounts),
 * cookies and the query string never go to Sentry, nor do auth headers or the client IP.
 */
export function scrubEvent<T extends Sentry.Event>(event: T): T {
  if (event.request) {
    delete event.request.data;
    delete event.request.cookies;
    delete event.request.query_string;
    if (event.request.headers) {
      for (const name of Object.keys(event.request.headers)) {
        if (SENSITIVE_HEADERS.has(name.toLowerCase())) {
          delete event.request.headers[name];
        }
      }
    }
  }
  if (event.user) event.user = { id: event.user.id };
  return event;
}

/** Does nothing without a DSN, so development and CI never talk to Sentry. */
export function initSentry(options: {
  dsn?: string;
  environment: string;
  release?: string;
}): boolean {
  if (!options.dsn) return false;
  Sentry.init({
    dsn: options.dsn,
    environment: options.environment,
    release: options.release,
    // Errors only. Performance tracing needs Sentry to start before any other import.
    tracesSampleRate: 0,
    beforeSend: scrubEvent,
  });
  return true;
}

/** Sends one unexpected error, tagged so it can be matched with the log lines of its request. */
export function reportError(
  exception: unknown,
  tags: Record<string, string | undefined> = {},
) {
  const store = requestContext.getStore();
  Sentry.withScope((scope) => {
    if (store) scope.setTag('requestId', store.requestId);
    if (store?.userId) scope.setUser({ id: store.userId });
    for (const [key, value] of Object.entries(tags)) {
      if (value) scope.setTag(key, value);
    }
    Sentry.captureException(exception);
  });
}
