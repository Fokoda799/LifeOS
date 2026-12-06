import type { BackupSectionResult, RestoreMode } from '@lifeos/shared';
import type { Prisma } from '../../generated/prisma/client';
import type { ZodType } from 'zod';

export type Db = Prisma.TransactionClient;

export type RestoreContext = {
  db: Db;
  userId: string;
  mode: RestoreMode;
  /** section key -> id in the file -> id in the database. Later sections look up earlier ones. */
  ids: Map<string, Map<string, string>>;
};

/**
 * One kind of data in a backup. To back up a new Money table: write a section, add it to
 * MoneyModule's providers and register it (see BackupRegistry). Nothing else changes.
 */
export interface BackupSection {
  /** The key in the file's `data`. Never rename it once released. */
  readonly key: string;
  /** Restore order: sections that others point to come first. Wipe runs in reverse. */
  readonly order: number;
  export(userId: string, db: Db): Promise<unknown[]>;
  wipe(userId: string, db: Db): Promise<void>;
  restore(ctx: RestoreContext, rows: unknown[]): Promise<BackupSectionResult>;
}

export const MAX_PROBLEMS = 5;

export function emptyResult(): BackupSectionResult {
  return { created: 0, skipped: 0, failed: 0, problems: [] };
}

export function addProblem(r: BackupSectionResult, message: string) {
  r.failed += 1;
  if (r.problems.length < MAX_PROBLEMS) r.problems.push(message);
}

/** Validates each row on its own; bad rows are reported, the rest go on. */
export function parseRows<T>(
  rows: unknown[],
  schema: ZodType<T>,
  result: BackupSectionResult,
): T[] {
  const ok: T[] = [];
  rows.forEach((row, i) => {
    const parsed = schema.safeParse(row);
    if (parsed.success) ok.push(parsed.data);
    else {
      const issue = parsed.error.issues[0];
      addProblem(
        result,
        `#${i + 1}: ${issue.path.join('.') || 'row'} ${issue.message}`,
      );
    }
  });
  return ok;
}

export const chunk = <T>(items: T[], size: number): T[][] => {
  const out: T[][] = [];
  for (let i = 0; i < items.length; i += size)
    out.push(items.slice(i, i + size));
  return out;
};

export const idMap = (ctx: RestoreContext, key: string) => {
  let m = ctx.ids.get(key);
  if (!m) {
    m = new Map();
    ctx.ids.set(key, m);
  }
  return m;
};
