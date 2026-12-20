# LifeOS: agent guide

Read this first. It applies to Claude Code, Codex and any other coding agent working in this repo.

## What this is

A self-improvement platform: one web app with several tools (Money first, then Tasks, then Training). Each tool later gets its own Flutter app that uses the same API.

Work is tracked by task ID (P0-01, P1-02, ...) in `LifeOS-Tracker.xlsx`. When asked to do a task ID, do only that task.

## Layout

```
apps/web        Next.js (App Router), the platform UI
apps/api        NestJS REST API + Prisma + OpenAPI
packages/shared Zod schemas and types used by web and api (built with tsup, CJS + ESM)
packages/config shared tsconfig base
docker-compose.yml  Postgres 16
```

## Commands

```bash
pnpm install && pnpm --filter api db:generate     # fresh clone setup
pnpm db:up | db:down | db:logs                    # Postgres via docker compose
pnpm dev                                          # web :3000, api :4000 (prefix /api/v1)
pnpm typecheck | lint | format:check | build | test
pnpm --filter api exec prisma migrate dev --name <name>
pnpm --filter api db:generate                     # REQUIRED after every migrate or schema change
pnpm --filter @lifeos/shared build                # after editing packages/shared
```

API docs (development only): http://localhost:4000/docs, spec at /docs-json.

## Environment

- Postgres runs in Docker on host port **5431**. `DATABASE_URL` is in the root `.env`.
- A new API env var goes in three places: `apps/api/src/config/env.ts` (Zod), `.env.example`, and your local `.env`. Web vars go in `apps/web/src/env.ts` and `apps/web/.env.example`.
- Never commit `.env`, and never paste real tokens or secrets into chats or issues.

## Version pins and gotchas

- **TypeScript 6.x everywhere.** TypeScript 7 has no compiler API, so `tsup --dts` fails. Do not upgrade until tsup supports it.
- **Prisma 7.x stable** (7.10.1 when this was written). CLI, `@prisma/client` and `@prisma/adapter-pg` must share one version. Do not use RC or `next` tags.
- `prisma migrate dev` does **not** generate the client in Prisma 7. Always run `prisma generate` after it.
- The client is generated to `apps/api/src/generated/prisma` (gitignored, CommonJS via `moduleFormat = "cjs"`). Import from `../generated/prisma/client`. Never edit generated files.
- `prisma.config.ts` loads the root `.env`. The app connects through `@prisma/adapter-pg` in `PrismaService`.
- **Zod 4.** OpenAPI schemas come from `z.toJSONSchema(schema, { target: "openapi-3.0" })` via `apps/api/src/common/openapi.ts`. We deliberately do not use `nestjs-zod`.
- Prisma's CLI adds helper folders (`.agents`, `.claude`, `.windsurf`, `skills-lock.json`) to `apps/api`. They are gitignored; leave them on disk.
- API lint is `oxlint --type-aware`. Web uses ESLint from create-next-app. Prettier runs on commit via husky + lint-staged.

## Architecture rules

- **Modular monolith.** Each tool lives in its own module folder. Tools never import each other; they share only `auth`, `users`, `common` and `prisma`.
- Controllers handle HTTP only. Services hold business rules. Only services or repositories talk to Prisma.
- **Validation:** schemas live in `packages/shared` and are used by both the API and web forms. The API uses `ZodValidationPipe(schema)`. New endpoints also get `@ZodBody`, `@ZodResponse` and `@ApiErrors` so the OpenAPI spec stays accurate.
- **Auth:** a global `JwtAuthGuard` protects every route unless it has `@Public()`. Web uses httpOnly cookies (`access_token`, `refresh_token`). Mobile sends `x-client: mobile` and gets tokens in the JSON body, then uses `Authorization: Bearer`. Refresh tokens are opaque, HMAC-hashed in the database and rotated; reusing an old one revokes its whole family. Do not change this design without asking.
- - Password reset uses the same email-code flow as registration (`/forgot-password/*`, shared `VerifyStep`). A reset revokes every refresh token for the user. The flow state (email, verified token) lives only in memory in `RegisterFlowProvider`, never in URLs or storage.
- **Tools are opt-in per user.** `UserTool` rows say which tools an account has added; new accounts start with none. Every route of a tool module must use `@RequireTool("<id>")` (from `users/tool-access`) in addition to the ownership filter, and the tool module imports `UsersModule`. Removing a tool only sets `removedAt`: its data stays. Deleting data is a separate flow with a 30-day grace period (P1-14). To ship a new tool: add it to `toolIds` and `availableToolIds` in `packages/shared/src/tools.ts` and to the Prisma `ToolId` enum (new migration).
- **Errors:** everything goes through `AllExceptionsFilter` and returns `{ statusCode, error, message, errors?, path, timestamp }`. Throw Nest `HttpException`s.
- **Ownership:** every query on user data must filter by the authenticated user's id. No exceptions.
- - Accounts are created only through the email-verified flow: `register/start → verify → complete`. Password reset is `password/forgot → verify → reset` and revokes every session. `start` endpoints always answer 202 (no account enumeration). Dev mail goes to Mailpit (`localhost:8025`); production uses SMTP env vars (`MAIL_*`).
- **Deleting tool data.** Settings → "Your data" schedules a deletion (`UserTool.deletionScheduledFor`, 30 days, `TOOL_DATA_GRACE_DAYS`) and hides the tool; a daily job (03:00 UTC, `ToolDataPurgeService`) erases it. Every tool module that stores user data must register a `ToolDataPurger` (see `MoneyDataPurger`) that deletes ALL of that user's data for the tool, children before parents. When you add a table to a tool, add it to that tool's purger. Without a purger the job skips the tool and logs a warning. Re-adding a tool cancels a pending deletion.
- Tool tables carry a plain userId with an index and no Prisma relation to User. Tools never edit auth.prisma. Each tool owns prisma/schema/<tool>.prisma.
- Cleanup of a tool's data goes through its ToolDataPurger. There is no database cascade for tool tables.
- Code is grouped by feature (money/accounts, money/categories). A new tool is a folder with its own module and purger, plus a schema file.

## Logging and error tracking

- API logs go through Nest's `Logger` (never `console.log`). `LOG_FORMAT=json` (the production default) writes one JSON object per line; `pretty` is for a terminal. `LOG_LEVEL` picks the lowest level shown. Lines written while handling a request carry its `requestId` (also returned in the `X-Request-Id` response header) and `userId`, via `common/request-context.ts`.
- **Never log secrets or personal data**: passwords, tokens, verification codes, cookies, request bodies, notes, amounts. Log ids and counts. The per-request line logs only method, route pattern, status and duration.
- Sentry is optional and off without a DSN (`SENTRY_DSN` for the API, `NEXT_PUBLIC_SENTRY_DSN` for the web). It reports errors only (no tracing, no session replay). Every 5xx and failed background job goes through `reportError` (`common/sentry.ts`); 4xx never do. `scrubEvent` strips bodies, cookies, query strings and auth headers on both sides. Source map upload needs `SENTRY_AUTH_TOKEN`, `SENTRY_ORG` and `SENTRY_PROJECT` in the deploy environment only.
- In `@sentry/nextjs` v11, `withSentryConfig` is imported from `@sentry/nextjs/config`.

## Money rules (non-negotiable)

- Store amounts as integer minor units (`BigInt` in Prisma), never floats. Amounts are positive; the transaction type (INCOME, EXPENSE, TRANSFER) gives the sign.
- Every amount has a currency. Default is MAD. Format only at the UI edge with `Intl`.
- Account balances are computed from transactions, never stored as editable numbers.
- **Money on the wire:** amounts are strings of whole minor units, e.g. `"150000"` = 1,500.00 MAD (`minorUnitsSchema` in `packages/shared/src/money.ts`). Prisma stores `BigInt`; convert only in mappers (`BigInt(str)` in, `.toString()` out), never with `Number`. Transaction amounts are positive. An account's `openingBalance` may be negative (existing debt), its `currency` is fixed after creation, and `balance` is always computed (opening + transactions).
- Money logic needs unit tests (target 90% coverage).

## Frontend rules

- Locales: `en`, `fr`, `ar` via next-intl. No hard-coded user-facing strings. Arabic is RTL.
- Use logical CSS utilities (`ms-`, `me-`, `ps-`, `pe-`, `start-`, `end-`, `text-start`). Never `left`/`right`. `components.json` has `"rtl": true`, so `shadcn add` converts new components itself.
- Light is the default theme, dark is available (`.dark`). Never use raw hex in components; use tokens from `apps/web/src/app/globals.css` (`bg-background`, `bg-card`, `text-muted-foreground`, `bg-primary`, `text-income`, `text-expense`).
- Accent: the platform is purple. A wrapper with `data-tool="money" | "tasks" | "training"` swaps `--primary` to that tool's color (Money teal, Tasks blue, Training orange), so shadcn components re-theme automatically. The app shell sets `data-tool` from the route.
- Style: flat surfaces, 2px borders instead of shadows, rounded corners, chunky buttons with a darker bottom lip (`Button` in `components/ui/button.tsx`). Keep data tables and charts calm.
- Fonts: Nunito (Latin) with Baloo Bhaijaan 2 (Arabic). Money uses `tabular-nums`.
- UI components are shadcn/ui (Radix) in `apps/web/src/components/ui`.

## Deployment

Vercel (web + API as two projects) and Neon; the runbook is `docs/deployment.md`.

- The browser calls `/api/v1/*` on the web origin; `apps/web/src/proxy.ts` rewrites it to `API_ORIGIN`. Keep it that way: cookies are `SameSite=Lax`.
- Vercel overwrites `X-Forwarded-For`, so the proxy sends the visitor IP in `x-lifeos-client-ip` with `PROXY_SECRET`. `common/client-key.ts` trusts that header only when the secret matches. Never trust it otherwise.
- Serverless functions do not run `@Cron`. In production `INTERNAL_SCHEDULER=false` and Vercel Cron calls `GET /api/v1/cron/<job>` (bearer `CRON_SECRET`). A new scheduled job must register itself in `CronRegistry` and be added to `apps/api/vercel.json`.
- Migrations are run by hand (`migrate.yml` workflow) with the direct Neon URL, never at deploy time.

- Planned stack: React Hook Form + Zod, TanStack Query, Recharts.
- RTL: direction comes from `DirectionProvider` in the locale layout. Icons that point a direction (chevrons, arrows, "back") get `rtl:rotate-180` (or `rtl:-scale-x-100`). Never use `space-x-*`, use `gap-*`.
- Money amounts (sign + currency + number) render inside `<bdi dir="ltr">` so signs and currency never reorder in RTL. User-written text (task titles, notes, names) gets `dir="auto"`.
- Tools are defined once in `features/tools/registry.ts` (login showcase, later the sidebar switcher). New tool = registry entry + `[data-tool="<id>"]` block in `globals.css` + messages `Tools.<id>.*` + a preview in `previews.tsx`.
- App shell: the active tool comes from the pathname (`activeToolId` in `features/shell/navigation.ts`) and is set as `data-tool` on the shell root (repeat it on portals like Sheet). Sidebar links per context live in `navigation.ts`; flip `enabled: true` when a page ships.
- **Tools are opt-in.** The sidebar switcher, command palette and dashboard read the user's added tools with `useUserTools()` / `useAddedToolIds()` (`features/tools/use-user-tools.ts`). `/tools` is the gallery with details and remove dialogs. Every tool's route folder has a `layout.tsx` wrapping its pages in `<ToolGate toolId="…">`, the web counterpart of the API's `@RequireTool`. A new tool needs `Tools.<id>.{name,tagline,description,features.*}` in all three message files.

- **Welcome tour.** The first-login tour uses Driver.js and lives in `features/onboarding/`. Steps are listed in `tour-steps.ts` and point at `data-tour="..."` markers in the shell; a step whose target isn't on screen is skipped (phones, for instance). Completion is stored per user (`User.onboardingCompletedAt`, exposed as `onboardingCompleted`), and Settings can replay it. A new tool or major feature that changes the first steps a user takes should add or edit a step and its `Onboarding.steps.<key>` texts in all three message files. Tour CSS uses theme tokens only.

## Privacy and user data

- Every tool that stores user data registers a `ToolDataPurger` (`users/tools/tool-data.ts`) with `purge` and `export`. "Download my data" (`GET /users/me/export`) and "Delete account" (`DELETE /users/me`, password required) loop over the registry, so a tool that skips it leaks data on export and survives deletion.
- The privacy policy and terms live in `apps/web/src/features/legal/` (en/fr/ar). Change them whenever we start storing something new or add a processor, and bump `LEGAL_UPDATED`.

## Working style

- One tracker task at a time. Small commits using conventional messages (`feat:`, `fix:`, `chore:`).
- Before saying a task is done: `pnpm typecheck && pnpm lint && pnpm --filter api build`.
- Ask before: changing auth, writing a migration that drops data, adding a dependency for something we already solve, or upgrading a major version.
- Never edit an applied migration. Create a new one.
- CI (`.github/workflows/ci.yml`) runs shared build, prisma generate, typecheck, lint, format:check, test and build on every push and PR. Keep it green. A new required env var needs a dummy value in the workflow.
