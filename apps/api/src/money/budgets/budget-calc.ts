import type { Budget, BudgetHistory } from '@lifeos/shared';
import { toMonth } from './budget-months';

export type BudgetRow = {
  id: string;
  categoryId: string | null;
  scopeKey: string;
  currency: string;
  amount: bigint;
  startsOn: Date;
};

export type SpentRow = {
  categoryId: string | null;
  currency: string;
  sum: bigint;
};

export type BudgetProgress = {
  row: BudgetRow;
  spent: bigint;
};

/**
 * The limits in force in a month: per category and currency, the latest row that starts on
 * or before it. A row with amount 0 ends the budget, so it is dropped.
 */
export function effectiveRows(
  rows: BudgetRow[],
  monthStartDate: Date,
): BudgetRow[] {
  const latest = new Map<string, BudgetRow>();
  for (const row of rows) {
    if (row.startsOn > monthStartDate) continue;
    const key = `${row.scopeKey}|${row.currency}`;
    const current = latest.get(key);
    if (!current || row.startsOn > current.startsOn) latest.set(key, row);
  }
  return [...latest.values()].filter((r) => r.amount > 0n);
}

/** Adds what was spent. The overall limit counts every category in its currency. */
export function withProgress(
  rows: BudgetRow[],
  spent: SpentRow[],
): BudgetProgress[] {
  return rows.map((row) => ({
    row,
    spent: spent
      .filter(
        (s) =>
          s.currency === row.currency &&
          (row.categoryId === null || s.categoryId === row.categoryId),
      )
      .reduce((sum, s) => sum + s.sum, 0n),
  }));
}

export function toBudgetDto({ row, spent }: BudgetProgress): Budget {
  return {
    id: row.id,
    categoryId: row.categoryId,
    currency: row.currency,
    amount: row.amount.toString(),
    spent: spent.toString(),
    remaining: (row.amount - spent).toString(),
    startsOn: toMonth(row.startsOn),
  };
}

/**
 * One month's limit, spent and leftover per currency. With an overall limit that is the
 * figure. Without one, the category limits are added up.
 */
export function monthTotals(
  month: string,
  progress: BudgetProgress[],
): BudgetHistory['months'] {
  const byCurrency = new Map<string, BudgetProgress[]>();
  for (const p of progress) {
    byCurrency.set(p.row.currency, [
      ...(byCurrency.get(p.row.currency) ?? []),
      p,
    ]);
  }
  return [...byCurrency.entries()]
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([currency, items]) => {
      const overall = items.find((p) => p.row.categoryId === null);
      const used = overall ? [overall] : items;
      const limit = used.reduce((sum, p) => sum + p.row.amount, 0n);
      const spent = used.reduce((sum, p) => sum + p.spent, 0n);
      return {
        month,
        currency,
        limit: limit.toString(),
        spent: spent.toString(),
        leftover: (limit - spent).toString(),
      };
    });
}
