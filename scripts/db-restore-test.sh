#!/usr/bin/env bash
# Restores an encrypted backup into a SCRATCH database and checks it.
#   TARGET_DATABASE_URL=postgresql://.../scratch BACKUP_PASSPHRASE=<secret> \
#   [SOURCE_DATABASE_URL=<url of the database the backup came from>] \
#   scripts/db-restore-test.sh <file.dump.gpg>
# Refuses to touch a non-local target unless ALLOW_REMOTE_RESTORE=1, so it can never overwrite production by accident.
# With SOURCE_DATABASE_URL it also checks that the restored tables match the source.
set -euo pipefail

FILE="${1:?usage: db-restore-test.sh <file.dump.gpg>}"
: "${TARGET_DATABASE_URL:?set TARGET_DATABASE_URL (a scratch database)}"
: "${BACKUP_PASSPHRASE:?set BACKUP_PASSPHRASE}"

host=$(printf '%s' "$TARGET_DATABASE_URL" | sed -E 's#^[a-z]+://([^@/]*@)?([^:/?]+).*#\2#')
case "$host" in
  localhost|127.0.0.1|::1) ;;
  *) [ "${ALLOW_REMOTE_RESTORE:-}" = "1" ] || { echo "refusing to restore into '$host' (set ALLOW_REMOTE_RESTORE=1 if it really is a scratch database)" >&2; exit 2; } ;;
esac

psqlq() { psql "$1" -X -A -t -q -v ON_ERROR_STOP=1 -c "$2"; }

echo "Restoring $FILE into $host ..."
gpg --batch --quiet --pinentry-mode loopback --passphrase-fd 3 -d "$FILE" 3<<<"$BACKUP_PASSPHRASE" \
  | pg_restore --no-owner --no-privileges --exit-on-error --dbname "$TARGET_DATABASE_URL"

TABLES_SQL="select table_name from information_schema.tables where table_schema='public' and table_type='BASE TABLE' order by 1"
tables=$(psqlq "$TARGET_DATABASE_URL" "$TABLES_SQL")
[ -n "$tables" ] || { echo "FAIL  no tables restored" >&2; exit 1; }

migrations=$(psqlq "$TARGET_DATABASE_URL" 'select count(*) from "_prisma_migrations"')
[ "$migrations" -gt 0 ] || { echo "FAIL  _prisma_migrations is empty" >&2; exit 1; }
echo "PASS  $(echo "$tables" | wc -l | tr -d ' ') tables restored, $migrations migrations recorded"

if [ -n "${SOURCE_DATABASE_URL:-}" ]; then
  src=$(psqlq "$SOURCE_DATABASE_URL" "$TABLES_SQL")
  [ "$src" = "$tables" ] || { echo "FAIL  table list differs from the source" >&2; diff <(echo "$src") <(echo "$tables") >&2 || true; exit 1; }
  echo "PASS  table list matches the source"
fi

echo "Row counts:"
while read -r t; do
  printf '  %-32s %s\n' "$t" "$(psqlq "$TARGET_DATABASE_URL" "select count(*) from \"$t\"")"
done <<<"$tables"
echo "Restore test passed."
