import type { Event } from '@sentry/node';
import { describe, expect, it, vi } from 'vitest';

import { initSentry, reportError, scrubEvent } from './sentry';
import { requestContext } from './request-context';

const { init, captureException, setTag, setUser } = vi.hoisted(() => ({
  init: vi.fn(),
  captureException: vi.fn(),
  setTag: vi.fn(),
  setUser: vi.fn(),
}));
vi.mock('@sentry/node', () => ({
  init,
  captureException,
  withScope: (fn: (scope: unknown) => void) => fn({ setTag, setUser }),
}));

describe('initSentry', () => {
  it('does nothing without a DSN', () => {
    expect(initSentry({ environment: 'development' })).toBe(false);
    expect(init).not.toHaveBeenCalled();
  });

  it('starts errors-only with no personal data when a DSN is set', () => {
    expect(
      initSentry({
        dsn: 'https://k@o0.ingest.sentry.io/1',
        environment: 'production',
      }),
    ).toBe(true);
    expect(init).toHaveBeenCalledWith(
      expect.objectContaining({
        tracesSampleRate: 0,
        environment: 'production',
        beforeSend: scrubEvent,
      }),
    );
  });
});

describe('scrubEvent', () => {
  it('removes bodies, cookies, query strings and auth headers', () => {
    const event: Event = {
      request: {
        data: { password: 'hunter2' },
        cookies: { refresh_token: 'abc' },
        query_string: 'q=salary',
        headers: {
          Authorization: 'Bearer x',
          Cookie: 'a=b',
          'User-Agent': 'curl',
        },
      },
      user: { id: 'u1', email: 'a@b.c', ip_address: '1.2.3.4' },
    };
    const clean = scrubEvent(event);
    expect(clean.request).toEqual({ headers: { 'User-Agent': 'curl' } });
    expect(clean.user).toEqual({ id: 'u1' });
  });

  it('copes with an event that has no request', () => {
    expect(scrubEvent({ message: 'x' })).toEqual({ message: 'x' });
  });
});

describe('reportError', () => {
  it('tags the request id and user, and skips empty tags', () => {
    const error = new Error('boom');
    requestContext.run({ requestId: 'req-12345678', userId: 'u1' }, () =>
      reportError(error, { route: 'GET /x', job: undefined }),
    );
    expect(setTag).toHaveBeenCalledWith('requestId', 'req-12345678');
    expect(setTag).toHaveBeenCalledWith('route', 'GET /x');
    expect(setTag).not.toHaveBeenCalledWith('job', undefined);
    expect(setUser).toHaveBeenCalledWith({ id: 'u1' });
    expect(captureException).toHaveBeenCalledWith(error);
  });
});
