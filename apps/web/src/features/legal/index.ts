import { TOOL_DATA_GRACE_DAYS } from "@lifeos/shared";
import { ar } from "./ar";
import { en } from "./en";
import { fr } from "./fr";
import type { LegalContent } from "./types";

/** How long encrypted database backups are kept (see docs/backups.md). */
export const BACKUP_RETENTION_DAYS = 30;

const params = { graceDays: TOOL_DATA_GRACE_DAYS, backupDays: BACKUP_RETENTION_DAYS };
const byLocale = { en, fr, ar } as const;

export function legalContent(locale: string): LegalContent {
  const build = byLocale[locale as keyof typeof byLocale] ?? en;
  return build(params);
}

export { LEGAL_UPDATED } from "./types";
