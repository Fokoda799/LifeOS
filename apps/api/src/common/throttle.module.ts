import { Module } from '@nestjs/common';
import { APP_GUARD } from '@nestjs/core';
import { ThrottlerGuard, ThrottlerModule } from '@nestjs/throttler';
import type { Response } from 'express';
import { clientKey } from './client-key';

const MINUTE_MS = 60_000;

/** Per IP address, for every route that doesn't set its own limit. */
export const DEFAULT_LIMIT_PER_MINUTE = 300;

/** For routes that can be brute-forced or abused (sign-in, codes, password reset). */
export const strictLimit = (perMinute: number) => ({
  default: { ttl: MINUTE_MS, limit: perMinute },
});

/**
 * Rate limiting for the whole API. List this module BEFORE the module that registers the auth
 * guard in AppModule's imports: global guards run in registration order, and a request with a
 * bad token must still count toward the limit.
 */
@Module({
  imports: [
    ThrottlerModule.forRoot({
      throttlers: [
        { name: 'default', ttl: MINUTE_MS, limit: DEFAULT_LIMIT_PER_MINUTE },
      ],
      getTracker: (req, context) => {
        const { key, source } = clientKey(
          req as Parameters<typeof clientKey>[0],
          process.env.PROXY_SECRET,
        );
        // Lets a deployment check that the proxy's visitor IP really arrives (see docs/deployment.md).
        context
          .switchToHttp()
          .getResponse<Response>()
          .setHeader('x-ratelimit-source', source);
        return key;
      },
    }),
  ],
  providers: [{ provide: APP_GUARD, useClass: ThrottlerGuard }],
})
export class ThrottleModule {}
