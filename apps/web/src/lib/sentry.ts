import type { Breadcrumb, ErrorEvent } from "@sentry/nextjs";

/** Never leave the query string behind: it can hold search text or ids. */
function withoutQuery(url: string): string {
  const cut = url.search(/[?#]/);
  return cut === -1 ? url : url.slice(0, cut);
}

/** Last stop before an event leaves the app: no request bodies, cookies, query strings or auth headers. */
export function scrubEvent<T extends ErrorEvent>(event: T): T {
  if (event.request) {
    delete event.request.data;
    delete event.request.cookies;
    delete event.request.query_string;
    if (event.request.url) event.request.url = withoutQuery(event.request.url);
    if (event.request.headers) {
      for (const name of Object.keys(event.request.headers)) {
        if (["authorization", "cookie", "set-cookie"].includes(name.toLowerCase())) {
          delete event.request.headers[name];
        }
      }
    }
  }
  if (event.user) event.user = { id: event.user.id };
  return event;
}

export function scrubBreadcrumb(breadcrumb: Breadcrumb): Breadcrumb {
  const url = breadcrumb.data?.url;
  if (breadcrumb.data && typeof url === "string") {
    breadcrumb.data = { ...breadcrumb.data, url: withoutQuery(url) };
  }
  return breadcrumb;
}

const dsn = process.env.NEXT_PUBLIC_SENTRY_DSN || undefined;

/**
 * Shared by the browser, the Node server and the edge runtime. With no
 * NEXT_PUBLIC_SENTRY_DSN, Sentry is off. Errors only: no performance tracing and no session
 * replay, because this app shows people's money.
 */
export const sentryOptions = {
  dsn,
  enabled: Boolean(dsn),
  environment: process.env.NODE_ENV,
  tracesSampleRate: 0,
  beforeSend: scrubEvent,
  beforeBreadcrumb: scrubBreadcrumb,
};
