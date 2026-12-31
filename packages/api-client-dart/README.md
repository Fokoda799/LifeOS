# LifeOS Dart API client

A typed Dart client for the LifeOS API, generated from the API's OpenAPI spec. The Flutter apps (one per tool) depend on it instead of hand-writing HTTP calls.

- Generator: [OpenAPI Generator](https://openapi-generator.tech) `dart-dio` with `built_value` models (version pinned in `openapitools.json`).
- Output: `lifeos_api/`. It is generated code: never edit it by hand, and it is excluded from Prettier.
- Method names come from the API's operation ids, so `GET /training/football` becomes `footballList()`.

## Regenerate

Needs Node 22+, Java 11+ (`sudo dnf install java-latest-openjdk-headless` on Fedora) and, for the last step, the Dart or Flutter SDK.

```bash
pnpm dev                          # terminal 1: the API must be running
pnpm openapi:export               # terminal 2: writes apps/api/openapi.json
bash packages/api-client-dart/generate.sh
```

Run it again whenever an endpoint or a shared schema changes, then commit the result in the same pull request as the API change.

## Use it in a Flutter app

In the app's `pubspec.yaml`:

```yaml
dependencies:
  lifeos_api:
    path: ../../packages/api-client-dart/lifeos_api
```

Sign in with the header `x-client: mobile`. The API then returns `accessToken` and `refreshToken` in the response body instead of setting cookies. Send the access token as `Authorization: Bearer <token>` and keep both tokens in secure storage (P6-02 sets this up).

## Troubleshooting

- `Missing apps/api/openapi.json`: run `pnpm openapi:export` with the API running.
- Generator warnings about `oneOf` or `anyOf`: expected for the few union types (creating a transaction, creating a recurring rule). If a generated file does not compile, tell us which one so the API schema can be adjusted.
