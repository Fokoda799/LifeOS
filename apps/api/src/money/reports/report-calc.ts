import type { MonthlyReport } from '@lifeos/shared';

export type DayRow = {
  /** The calendar day, stored at UTC midnight. */
  date: Date;
  currency: string;
  type: 'income' | 'expense';
  sum: bigint;
};

/**
 * Buckets per-day totals into the given months (oldest first). Every month appears for each
 * currency that has any row in the window, so a trend has no gaps.
 */
export function monthlyReport(
  rows: DayRow[],
  months: string[],
): MonthlyReport['months'] {
  const known = new Set(months);
  const byCurrency = new Map<
    string,
    Map<string, { income: bigint; expense: bigint }>
  >();

  for (const row of rows) {
    const month = row.date.toISOString().slice(0, 7);
    if (!known.has(month)) continue;
    const perMonth = byCurrency.get(row.currency) ?? new Map();
    const cell = perMonth.get(month) ?? { income: 0n, expense: 0n };
    cell[row.type] += row.sum;
    perMonth.set(month, cell);
    byCurrency.set(row.currency, perMonth);
  }

  return [...byCurrency.keys()].sort().flatMap((currency) => {
    const perMonth = byCurrency.get(currency)!;
    return months.map((month) => {
      const { income, expense } = perMonth.get(month) ?? {
        income: 0n,
        expense: 0n,
      };
      return {
        month,
        currency,
        income: income.toString(),
        expense: expense.toString(),
        net: (income - expense).toString(),
      };
    });
  });
}
