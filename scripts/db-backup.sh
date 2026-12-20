#!/usr/bin/env bash
# Encrypted logical backup of the whole database.
#   DATABASE_URL=<direct url> BACKUP_PASSPHRASE=<secret> scripts/db-backup.sh [out-dir]
# Writes <out-dir>/lifeos-YYYYMMDD-HHMMSS.dump.gpg and prints its path.
# pg_dump must be the same major version as the server or newer.
set -euo pipefail

: "${DATABASE_URL:?set DATABASE_URL (use the direct, not the pooled, Neon string)}"
: "${BACKUP_PASSPHRASE:?set BACKUP_PASSPHRASE}"
OUT_DIR="${1:-backups}"
mkdir -p "$OUT_DIR"
FILE="$OUT_DIR/lifeos-$(date -u +%Y%m%d-%H%M%S).dump.gpg"

pg_dump --format=custom --no-owner --no-privileges "$DATABASE_URL" \
  | gpg --batch --yes --symmetric --cipher-algo AES256 \
        --pinentry-mode loopback --passphrase-fd 3 -o "$FILE" 3<<<"$BACKUP_PASSPHRASE"

[ -s "$FILE" ] || { echo "backup is empty" >&2; rm -f "$FILE"; exit 1; }
echo "$FILE"
