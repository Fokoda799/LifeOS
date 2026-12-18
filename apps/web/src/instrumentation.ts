import * as Sentry from "@sentry/nextjs";
import { sentryOptions } from "@/lib/sentry";

// Runs once when the server starts, for both the Node and the edge runtime.
export function register() {
  Sentry.init(sentryOptions);
}

// Errors thrown while rendering on the server or in route handlers.
export const onRequestError = Sentry.captureRequestError;
