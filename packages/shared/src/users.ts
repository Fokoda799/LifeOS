import { z } from "zod";
import { currencySchema, localeSchema, themSchema } from "./common";

export const updateProfileSchema = z.object({
  // null clears the name
  name: z.string().trim().min(1).max(80).nullable().optional(),
  locale: localeSchema.optional(),
  currency: currencySchema.optional(),
  them: themSchema.optional(),
  // true when the welcome tour is finished or skipped, false to run it again
  onboardingCompleted: z.boolean().optional(),
});

export type UpdateProfileInput = z.input<typeof updateProfileSchema>;

/** Deleting the whole account needs the current password. */
export const deleteAccountSchema = z.object({
  password: z.string().min(1).max(200),
});
export type DeleteAccountInput = z.infer<typeof deleteAccountSchema>;

/** "Download my data": the profile plus one entry per tool that stores data. */
export const accountExportSchema = z.object({
  formatVersion: z.literal(1),
  exportedAt: z.string(),
  user: z.object({
    id: z.string(),
    email: z.string(),
    name: z.string().nullable(),
    locale: z.string(),
    currency: z.string(),
    createdAt: z.string(),
  }),
  tools: z.record(z.string(), z.unknown()),
});
export type AccountExport = z.infer<typeof accountExportSchema>;
