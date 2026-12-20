# Deployment (Vercel + Neon)

Two Vercel projects from this one repo, one Neon database. No custom domain is needed.

```
browser ──> web (Vercel, apps/web) ──/api/v1/*──> api (Vercel, apps/api) ──> Neon Postgres
                     │                                   ▲
                     └ adds visitor IP + PROXY_SECRET    └ Vercel Cron calls /api/v1/cron/<job>
```

The browser only ever talks to the web project. `src/proxy.ts` rewrites `/api/v1/*` to the API project, so
auth cookies stay first-party (`SameSite=Lax` keeps working on the free `*.vercel.app` URLs). Mobile apps
can call the API project URL directly.

## 1. Secrets: never paste them in chats or issues

Generate each value yourself and type it into the Vercel dashboard:

```bash
openssl rand -base64 48   # run once per secret
```

## 2. Neon

1. Create a project (region close to your Vercel region).
2. Copy two connection strings: **pooled** (host contains `-pooler`) and **direct**.
3. Pooled goes into the API project as `DATABASE_URL`. Direct is only for migrations.

## 3. API project

Vercel > Add New > Project > import the repo.

- Root Directory: `apps/api`
- Node.js version: 24
- Build settings come from `apps/api/vercel.json` (builds `@lifeos/shared`, generates the Prisma client, builds Nest).

Environment variables:

| Name                                                          | Value                                                                           |
| ------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `DATABASE_URL`                                                | Neon **pooled** string                                                          |
| `DB_POOL_MAX`                                                 | `5`                                                                             |
| `WEB_ORIGIN`                                                  | the web project URL, e.g. `https://lifeos-web.vercel.app`                       |
| `TRUST_PROXY`                                                 | `true`                                                                          |
| `JWT_ACCESS_SECRET`, `JWT_REFRESH_SECRET`, `CODE_HMAC_SECRET` | three different random secrets                                                  |
| `MAIL_*`                                                      | a real SMTP account (see Mail)                                                  |
| `INTERNAL_SCHEDULER`                                          | `false` (functions sleep, so Vercel Cron triggers the jobs instead)             |
| `CRON_SECRET`                                                 | random, 16+ chars. Vercel sends it as `Authorization: Bearer` to the cron paths |
| `PROXY_SECRET`                                                | random, 32+ chars. Same value as in the web project                             |
| `VERCEL_SUPPORT_LARGE_REQUEST_BODY`                           | `1` (optional, see Limits)                                                      |

## 4. Web project

Second project from the same repo.

- Root Directory: `apps/web`
- Build settings come from `apps/web/vercel.json`.

| Name                     | Value                                                     |
| ------------------------ | --------------------------------------------------------- |
| `NEXT_PUBLIC_API_URL`    | `/api/v1`                                                 |
| `API_ORIGIN`             | the API project URL, e.g. `https://lifeos-api.vercel.app` |
| `PROXY_SECRET`           | same value as the API project                             |
| `NEXT_PUBLIC_SENTRY_DSN` | optional                                                  |

`NEXT_PUBLIC_*` is baked in at build time, so redeploy the web project after changing it.

## 5. Migrations

Deploys never touch the schema. After merging a migration, run it once against Neon:

- GitHub: add the secret `DATABASE_URL_DIRECT` (Neon **direct** string), then Actions > "Migrate production database" > Run workflow.
- Or locally: `DATABASE_URL='<direct string>' pnpm --filter api exec prisma migrate deploy`

Run it before promoting an API deploy that needs the new columns. Migrations here are additive; for a
data-dropping one, back up first (Settings > Backup in the app).

## 6. Smoke test

```bash
scripts/smoke.sh https://<web>.vercel.app            # public checks
scripts/smoke.sh https://<web>.vercel.app '<CRON_SECRET>'   # also runs both cron jobs once
```

It checks the login page, `/api/v1/health` (database up), a 401 on `/auth/me`, that the API sees the
visitor IP (`x-ratelimit-source: forwarded`), HSTS, and that cron refuses callers without the secret.
If the "forwarded" check fails, `PROXY_SECRET` differs between the two projects (or is unset).

## 7. Rollback

Vercel > project > Deployments > pick the previous good one > Promote to Production (per project).
Migrations are not rolled back; keep them backward-compatible with the previous API version.

## Mail

Register needs a 6-digit emailed code, so production needs real SMTP. Without a domain, use a provider that
allows a verified single sender address (check its current free limits). Set `MAIL_HOST`, `MAIL_PORT`,
`MAIL_USER`, `MAIL_PASSWORD`, `MAIL_FROM`.

## Limits and caveats

- **Request body 4.5 MB** on Vercel Functions. Backup restore accepts up to 25 MB in the API, so larger
  files fail unless `VERCEL_SUPPORT_LARGE_REQUEST_BODY=1` (20 MiB, beta) is set on the API project.
- **Cron on Hobby** runs at most once a day with up to ~15 minutes of jitter. Both jobs are daily, so this fits.
- **Hobby is non-commercial.** Move to Pro before charging anyone.
- **Cold starts** make the first request after idle slower; Neon also wakes from suspend on its free tier.
- Rate limits are per visitor only while `x-ratelimit-source` is `forwarded`. If the secret is wrong the API
  falls back to the proxy's IP and everyone shares one bucket.
