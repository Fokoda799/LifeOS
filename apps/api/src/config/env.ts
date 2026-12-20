import { z } from 'zod';

export const envSchema = z.object({
  NODE_ENV: z
    .enum(['development', 'test', 'production'])
    .default('development'),
  PORT: z.coerce.number().default(4000),
  WEB_ORIGIN: z.string().url().default('http://localhost:3000'),
  // Set to true behind a reverse proxy (Vercel, nginx, a load balancer) so rate limiting sees
  // the real client IP. Leave false when the API is reached directly.
  TRUST_PROXY: z
    .enum(['true', 'false'])
    .default('false')
    .transform((v) => v === 'true'),
  DATABASE_URL: z.string().min(1),
  // Connections this process may open to Postgres. Keep it low behind a connection pooler.
  DB_POOL_MAX: z.coerce.number().int().positive().default(10),
  // true: @Cron jobs run inside this process. false: an outside scheduler calls /api/v1/cron/<job>.
  INTERNAL_SCHEDULER: z.enum(['true', 'false']).default('true'),
  // Bearer token the outside scheduler (Vercel Cron) sends. Unset switches /api/v1/cron/* off.
  CRON_SECRET: z.preprocess(
    (v) => (v === '' ? undefined : v),
    z.string().min(16).optional(),
  ),
  // Shared with the web app's proxy so it can pass on the visitor's IP (see common/client-key.ts).
  PROXY_SECRET: z.preprocess(
    (v) => (v === '' ? undefined : v),
    z.string().min(32).optional(),
  ),
  JWT_ACCESS_SECRET: z.string().min(32),
  JWT_REFRESH_SECRET: z.string().min(32),
  JWT_ACCESS_TTL_SECONDS: z.coerce.number().int().positive().default(900),
  REFRESH_TTL_DAYS: z.coerce.number().int().positive().default(30),
  CODE_HMAC_SECRET: z.string().min(32),
  MAIL_HOST: z.string().default('localhost'),
  MAIL_PORT: z.coerce.number().default(1025),
  MAIL_USER: z.string().optional(),
  MAIL_PASS: z.string().optional(),
  MAIL_FROM: z.string().default('LifeOS <no-reply@lifeos.local>'),
  // Logging. json (one object per line) is for production, pretty for a terminal.
  LOG_LEVEL: z
    .enum(['fatal', 'error', 'warn', 'log', 'debug', 'verbose'])
    .default('log'),
  LOG_FORMAT: z.enum(['json', 'pretty']).optional(),
  // Error tracking. Leave SENTRY_DSN empty to turn it off.
  SENTRY_DSN: z.preprocess(
    (v) => (v === '' ? undefined : v),
    z.string().url().optional(),
  ),
  SENTRY_RELEASE: z.preprocess(
    (v) => (v === '' ? undefined : v),
    z.string().optional(),
  ),
});

export type Env = z.infer<typeof envSchema>;

export function validateEnv(config: Record<string, unknown>): Env {
  const parsed = envSchema.safeParse(config);
  if (!parsed.success) {
    const issues = parsed.error.issues
      .map((i) => `  - ${i.path.join('.')}: ${i.message}`)
      .join('\n');
    throw new Error(`Invalid environment variables:\n${issues}`);
  }
  return parsed.data;
}
