# Database backups and restore test

## What runs

`.github/workflows/db-backup.yml` runs every night at 02:30 UTC (and on demand: Actions > "Database backup" > Run workflow).

1. **backup**: `scripts/db-backup.sh` dumps the whole Neon database (`pg_dump`, custom format) and encrypts it
   with AES-256 (`gpg --symmetric`). The file is kept as a workflow artifact for **30 days**.
2. **restore-test**: restores that exact file into a throwaway Postgres 17 container with
   `scripts/db-restore-test.sh`, checks that tables and migration history are there, that the table list
   matches production, and prints row counts. If anything fails the run goes red and GitHub emails you.

So a green run means: a backup exists **and** it has been restored successfully today.

## One-time setup

GitHub repo > Settings > Secrets and variables > Actions:

| Secret                | Value                                                                      |
| --------------------- | -------------------------------------------------------------------------- |
| `DATABASE_URL_DIRECT` | Neon **direct** connection string (already added for the migrate workflow) |
| `BACKUP_PASSPHRASE`   | a long random passphrase you generate (`openssl rand -base64 48`)          |

**Also keep `BACKUP_PASSPHRASE` in your password manager.** If you lose it, every backup is unreadable.
Do not paste it in chats or issues.

## Restore for real (disaster recovery)

1. Download the newest artifact from the Actions run (a `.dump.gpg` file).
2. Create a **new, empty** Neon database (or branch) to restore into. Never restore over a live database.
3. Restore (needs `psql`, `pg_restore` and `gpg` installed):

```bash
export BACKUP_PASSPHRASE='<your passphrase>'
gpg --batch --pinentry-mode loopback --passphrase-fd 3 -d lifeos-2026….dump.gpg 3<<<"$BACKUP_PASSPHRASE" \
  | pg_restore --no-owner --no-privileges --exit-on-error --dbname "<direct url of the NEW database>"
```

4. Point the API project's `DATABASE_URL` at the new database (pooled string) and redeploy.
5. Run `scripts/smoke.sh` against the web URL.

To rehearse this without CI, create a scratch database locally and run:

```bash
TARGET_DATABASE_URL=postgresql://user:pass@localhost:5432/scratch \
BACKUP_PASSPHRASE=… scripts/db-restore-test.sh path/to/file.dump.gpg
```

It refuses non-local targets unless `ALLOW_REMOTE_RESTORE=1`, and the target database must be empty.

## Limits

- The dump is a snapshot, so you can lose up to a day of data. For finer recovery, Neon's own point-in-time
  restore (history window depends on your plan, see the Neon console) complements this; this workflow is
  the copy that lives outside Neon.
- GitHub disables scheduled workflows after 60 days without repository activity. If the repo goes quiet,
  re-enable it in the Actions tab (or push anything).
- Artifacts are stored by GitHub, private to people with access to the repo. They are encrypted anyway.
- The per-user backup in Settings (P2-13) is separate: it exports one user's money data as JSON.
