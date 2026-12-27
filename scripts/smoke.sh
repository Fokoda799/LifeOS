#!/usr/bin/env bash
# Checks a deployed LifeOS from the outside. Usage:
#   scripts/smoke.sh https://your-web.vercel.app [CRON_SECRET]
# With CRON_SECRET it also runs both scheduled jobs once.
set -u
WEB="${1:?usage: smoke.sh <web url> [cron secret]}"
WEB="${WEB%/}"
CRON_SECRET="${2:-}"
fail=0

check() { # name, ok(0/1), detail
  if [ "$2" -eq 0 ]; then echo "PASS  $1"; else echo "FAIL  $1  ($3)"; fail=1; fi
}
status() { curl -s -o /dev/null -w '%{http_code}' "$@"; }

code=$(status "$WEB/en/login")
[ "$code" = "200" ]; check "web serves the login page" $? "got $code"

body=$(curl -s "$WEB/api/v1/health")
echo "$body" | grep -q '"db":"up"'; check "API reachable through the web app, database up" $? "got: $body"

headers=$(curl -s -D - -o /dev/null "$WEB/api/v1/auth/me")
echo "$headers" | head -1 | grep -q " 401"; check "signed-out /auth/me answers 401" $? "$(echo "$headers" | head -1)"
echo "$headers" | tr -d '\r' | grep -iq '^x-ratelimit-source: forwarded$'
check "API sees each visitor's own IP (rate limits are per visitor)" $? "x-ratelimit-source was not 'forwarded': check PROXY_SECRET matches on both projects"
echo "$headers" | tr -d '\r' | grep -iq '^strict-transport-security:'
check "HSTS header present" $? "missing"

code=$(status "$WEB/api/v1/cron/recurring")
{ [ "$code" = "401" ] || [ "$code" = "404" ]; }; check "cron endpoint refuses callers without the secret" $? "got $code"

if [ -n "$CRON_SECRET" ]; then
  for job in recurring task-reminders tool-data-purge; do
    out=$(curl -s -H "Authorization: Bearer $CRON_SECRET" "$WEB/api/v1/cron/$job")
    echo "$out" | grep -q '"ok":true'; check "cron job $job runs" $? "got: $out"
  done
fi

[ "$fail" -eq 0 ] && echo "All checks passed." || echo "Some checks failed."
exit "$fail"
