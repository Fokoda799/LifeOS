import { AsyncLocalStorage } from 'node:async_hooks';

/** What every log line written while handling a request should carry. */
export type RequestContext = {
  requestId: string;
  /** Filled in by the auth guard, so it is read lazily. */
  readonly userId?: string;
};

export const requestContext = new AsyncLocalStorage<RequestContext>();
