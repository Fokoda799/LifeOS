import { z } from "zod";

/** Written into every backup file so a restore can recognise it. */
export const BACKUP_APP = "lifeos";
/** Bump when a section's rows change in a way an older reader would misread. */
export const BACKUP_VERSION = 1;
/** The largest backup (rows, all sections together) one restore accepts. */
export const MAX_BACKUP_ROWS = 200_000;

/**
 * One file with everything the tool stores. Each key of `data` is a section (accounts,
 * categories, …) and holds its rows. A restore ignores sections it doesn't know and treats
 * missing ones as empty, so files stay readable as sections are added.
 */
export const backupFileSchema = z.object({
  app: z.literal(BACKUP_APP),
  tool: z.literal("money"),
  version: z.number().int().min(1),
  exportedAt: z.iso.datetime(),
  data: z.record(z.string(), z.array(z.unknown())),
});
export type BackupFile = z.infer<typeof backupFileSchema>;

export const RESTORE_MODES = ["merge", "replace"] as const;
export const restoreModeSchema = z.enum(RESTORE_MODES);
export type RestoreMode = z.infer<typeof restoreModeSchema>;

/**
 * merge: adds what is missing. Accounts and categories are matched by name, so nothing is
 * duplicated and nothing is deleted.
 * replace: erases the tool's current data first, then loads the file. All or nothing.
 */
export const restoreBackupSchema = z.strictObject({
  mode: restoreModeSchema,
  backup: backupFileSchema,
});
export type RestoreBackupInput = z.input<typeof restoreBackupSchema>;

export const backupSectionResultSchema = z.object({
  created: z.number().int().min(0),
  /** Already there (merge), so left as it was. */
  skipped: z.number().int().min(0),
  /** Rows that could not be restored. */
  failed: z.number().int().min(0),
  /** The first few reasons, for display. */
  problems: z.array(z.string()),
});
export type BackupSectionResult = z.infer<typeof backupSectionResultSchema>;

export const restoreResultSchema = z.object({
  mode: restoreModeSchema,
  sections: z.record(z.string(), backupSectionResultSchema),
  /** Sections in the file that this version doesn't know. */
  ignored: z.array(z.string()),
});
export type RestoreResult = z.infer<typeof restoreResultSchema>;
