# End-to-end tests

Playwright drives the real web app and API in Chromium.

## Run

```bash
pnpm db:up                      # Postgres + Mailpit
pnpm --filter api prisma migrate deploy
pnpm dev                        # web :3000 and api :4000 (leave it running)
pnpm --filter web exec playwright install chromium   # once
pnpm e2e
```

Useful: `pnpm e2e --ui`, `pnpm e2e --headed`, `pnpm e2e --debug`.

## How it works

- `auth.setup.ts` registers one user through the UI (the 6-digit code is read from the Mailpit API on :8025), adds the Money tool and saves the session to `e2e/.auth/` (git-ignored).
- `money.spec.ts` reuses that session. `auth.spec.ts` runs signed out.
- The API rate-limits sign-up to 5 per minute, so a run registers only two users.
- Every run creates new `*@lifeos.test` users in the dev database. Delete them from Settings, or reset the DB with `docker compose down -v`.
- Override URLs with `E2E_BASE_URL` and `E2E_MAILPIT_URL`.
