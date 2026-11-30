import type { SpendingBreakdown, TransactionsSummary } from '@lifeos/shared';

export type SumRow = {
  currency: string;
  type: 'income' | 'expense' | 'transfer';
  sum: bigint;
};

/** Income, expense and net per currency. Transfers move money, they don't earn or spend it. */
export function summarize(rows: SumRow[]): TransactionsSummary['totals'] {
  const byCurrency = new Map<string, { income: bigint; expense: bigint }>();
  for (const r of rows) {
    if (r.type === 'transfer') continue;
    const t = byCurrency.get(r.currency) ?? { income: 0n, expense: 0n };
    t[r.type] += r.sum;
    byCurrency.set(r.currency, t);
  }
  return [...byCurrency.entries()]
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([currency, t]) => ({
      currency,
      income: t.income.toString(),
      expense: t.expense.toString(),
      net: (t.income - t.expense).toString(),
    }));
}

export type CategorySumRow = {
  categoryId: string | null;
  currency: string;
  sum: bigint;
};

/** Expense totals per category, grouped by currency (A to Z), largest first within each. */
export function breakdown(rows: CategorySumRow[]): SpendingBreakdown['items'] {
  return rows
    .filter((r) => r.sum > 0n)
    .sort((a, b) =>
      a.currency !== b.currency
        ? a.currency.localeCompare(b.currency)
        : a.sum === b.sum
          ? 0
          : a.sum > b.sum
            ? -1
            : 1,
    )
    .map((r) => ({
      categoryId: r.categoryId,
      currency: r.currency,
      total: r.sum.toString(),
    }));
}
