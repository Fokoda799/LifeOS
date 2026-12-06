/** What makes two transactions "the same" when re-importing a file. */
export type KeyedRow = {
  type: string;
  accountId: string;
  toAccountId: string | null;
  /** YYYY-MM-DD */
  date: string;
  /** Minor units as a string. */
  amount: string;
  note: string | null;
};

export function duplicateKey(r: KeyedRow): string {
  return [
    r.type,
    r.accountId,
    r.toAccountId ?? '',
    r.date,
    r.amount,
    (r.note ?? '').trim(),
  ].join('|');
}

export function countKeys(rows: KeyedRow[]): Map<string, number> {
  const counts = new Map<string, number>();
  for (const r of rows) {
    const key = duplicateKey(r);
    counts.set(key, (counts.get(key) ?? 0) + 1);
  }
  return counts;
}

/**
 * Splits rows into new ones and ones you already have. Matching is by count: if the file has two
 * identical lines and you already have one, one is skipped and one is created.
 */
export function takeDuplicates<T extends KeyedRow>(
  rows: T[],
  existing: Map<string, number>,
): { fresh: T[]; duplicates: T[] } {
  const left = new Map(existing);
  const fresh: T[] = [];
  const duplicates: T[] = [];
  for (const r of rows) {
    const key = duplicateKey(r);
    const n = left.get(key) ?? 0;
    if (n > 0) {
      left.set(key, n - 1);
      duplicates.push(r);
    } else {
      fresh.push(r);
    }
  }
  return { fresh, duplicates };
}
