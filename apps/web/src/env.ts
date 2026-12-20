import { z } from "zod";

const schema = z.object({
  // A full URL (local development) or a path such as /api/v1 (production, proxied by this app).
  NEXT_PUBLIC_API_URL: z
    .string()
    .refine(
      (v) => v.startsWith("/") || URL.canParse(v),
      "Expected a URL or a path starting with /",
    ),
  // Leave empty to turn error tracking off.
  NEXT_PUBLIC_SENTRY_DSN: z.preprocess(
    (v) => (v === "" ? undefined : v),
    z.string().url().optional(),
  ),
});

// Each variable must be written out literally so Next.js can inline it.
export const env = schema.parse({
  NEXT_PUBLIC_API_URL: process.env.NEXT_PUBLIC_API_URL,
  NEXT_PUBLIC_SENTRY_DSN: process.env.NEXT_PUBLIC_SENTRY_DSN,
});
