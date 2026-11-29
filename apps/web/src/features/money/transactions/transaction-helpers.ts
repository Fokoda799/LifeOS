import type { Account, Category, CreateTransactionInput, TransactionType } from "@lifeos/shared";

const pad = (n: number) => String(n).padStart(2, "0");

/** A calendar day in the viewer's time zone as "YYYY-MM-DD". `offsetDays` -1 is yesterday. */
export function localDay(offsetDays = 0): string {
  const d = new Date();
  d.setDate(d.getDate() + offsetDays);
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`;
}

/** A transfer goes to another account in the same currency. */
export function transferTargets(accounts: Account[], from: Account | undefined): Account[] {
  return accounts.filter((a) => a.id !== from?.id && a.currency === from?.currency);
}

/** Categories that fit the transaction type. `keepId` keeps one that was archived since. */
export function categoriesForType(
  categories: Category[],
  type: TransactionType,
  keepId?: string | null,
): Category[] {
  return categories.filter((c) => c.kind === type && (c.archivedAt === null || c.id === keepId));
}

export type TransactionDraft = {
  type: TransactionType;
  accountId: string;
  toAccountId: string;
  categoryId: string;
  date: string;
  note: string;
};

/** The API body for a new transaction. Transfers have no category, the rest no destination. */
export function buildCreateInput(draft: TransactionDraft, amount: string): CreateTransactionInput {
  const common = {
    amount,
    accountId: draft.accountId,
    date: draft.date,
    note: draft.note || undefined,
  };
  return draft.type === "transfer"
    ? { type: "transfer", toAccountId: draft.toAccountId, ...common }
    : { type: draft.type, categoryId: draft.categoryId, ...common };
}
