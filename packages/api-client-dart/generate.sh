#!/usr/bin/env bash
# Regenerates the Dart API client (lifeos_api/) from apps/api/openapi.json.
# See README.md in this folder.
set -euo pipefail
cd "$(dirname "$0")"

SPEC="../../apps/api/openapi.json"
OUT="lifeos_api"
NORMALIZED_SPEC="$(mktemp)"
trap 'rm -f "$NORMALIZED_SPEC"' EXIT

if [ ! -f "$SPEC" ]; then
  echo "Missing apps/api/openapi.json." >&2
  echo "Start the API (pnpm dev), then run: pnpm openapi:export" >&2
  exit 1
fi

node normalize-openapi.mjs "$SPEC" "$NORMALIZED_SPEC"
if ! command -v java >/dev/null 2>&1; then
  echo "Java 11 or newer is needed by the OpenAPI generator." >&2
  echo "Fedora: sudo dnf install java-latest-openjdk-headless" >&2
  exit 1
fi

# Start clean so endpoints that were removed from the API disappear from the client.
rm -rf "$OUT"
npx --yes @openapitools/openapi-generator-cli@2.45.0 generate \
  -i "$NORMALIZED_SPEC" \
  -g dart-dio \
  -o "$OUT" \
  -c openapi-generator-config.yaml
cp analysis_options.yaml "$OUT/analysis_options.yaml"

# The generated models use built_value, which needs a code generation step.
if command -v dart >/dev/null 2>&1; then
  (cd "$OUT" && dart pub get && dart run build_runner build --delete-conflicting-outputs)
  echo "Done: packages/api-client-dart/$OUT is generated and built."
else
  echo "Generated. Dart is not installed here, so run this next:"
  echo "  cd packages/api-client-dart/$OUT && dart pub get && dart run build_runner build --delete-conflicting-outputs"
fi
