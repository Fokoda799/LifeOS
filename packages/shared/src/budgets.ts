import { z } from "zod";
import { currencySchema } from "./common";
import { minorUnitsSchema } from "./money";
import { positiveMinorUnitsSchema } from "./transactions";

/** A calendar month, "YYYY-MM". */
export const monthSchema = z.string().regex(/^\d{4}-(0[1-9]|1[0-2])$/, "Use YYYY-MM");

export const budgetSchema = z.object({
  /** The budget that applies in the requested month. */
  id: z.string(),
  /** null = the overall limit for all spending. */
  categoryId: z.string().nullable(),
  currency: currencySchema,
  /** The monthly limit. */
  amount: minorUnitsSchema,
  /** Expenses in that month and currency (all categories for the overall limit). */
  spent: minorUnitsSchema,
  /** amount minus spent. Negative when over budget. */
  remaining: minorUnitsSchema,
  /** The first month this limit applies from. */
  startsOn: monthSchema,
});
export type Budget = z.infer<typeof budgetSchema>;

export const budgetsResponseSchema = z.object({
  month: monthSchema,
  budgets: z.array(budgetSchema),
});
export type BudgetsResponse = z.infer<typeof budgetsResponseSchema>;

export const listBudgetsQuerySchema = z.object({ month: monthSchema });
export type ListBudgetsQuery = z.output<typeof listBudgetsQuerySchema>;

/** Sets the monthly limit for a category (or overall) from `from` onwards. Earlier months keep theirs. */
export const setBudgetSchema = z.strictObject({
  categoryId: z.cuid().nullable(),
  currency: currencySchema,
  amount: positiveMinorUnitsSchema,
  from: monthSchema,
});
export type SetBudgetInput = z.input<typeof setBudgetSchema>;

/** Stops a budget from `from` onwards. Earlier months keep it. */
export const removeBudgetQuerySchema = z.object({ from: monthSchema });
export type RemoveBudgetQuery = z.output<typeof removeBudgetQuerySchema>;

export const budgetIdSchema = z.cuid();

export const MAX_HISTORY_MONTHS = 12;

export const budgetHistoryQuerySchema = z.object({
  /** The last month to include. */
  month: monthSchema,
  months: z.coerce.number().int().min(1).max(MAX_HISTORY_MONTHS).default(6),
});
export type BudgetHistoryQuery = z.output<typeof budgetHistoryQuerySchema>;

export const budgetHistorySchema = z.object({
  /** Oldest first. A month and currency appear only when a budget applied then. */
  months: z.array(
    z.object({
      month: monthSchema,
      currency: currencySchema,
      /** The overall limit if there was one, otherwise the sum of the category limits. */
      limit: minorUnitsSchema,
      spent: minorUnitsSchema,
      /** limit minus spent. Negative when over budget. */
      leftover: minorUnitsSchema,
    }),
  ),
});
export type BudgetHistory = z.infer<typeof budgetHistorySchema>;

/** A budget turns to "warning" at this share of the limit, and to "over" past it. */
export const BUDGET_WARNING_PERCENT = 80;

export type BudgetTone = "ok" | "warning" | "over";

/** How much of a limit is used (whole percent, rounded down, can pass 100) and its tone. */
export function budgetProgress(
  spent: string,
  amount: string,
): { percent: number; tone: BudgetTone } {
  const used = BigInt(spent);
  const limit = BigInt(amount);
  if (limit <= 0n) return { percent: 0, tone: "ok" };
  const percent = used <= 0n ? 0 : Number((used * 100n) / limit);
  const tone: BudgetTone =
    used > limit
      ? "over"
      : used * 100n >= limit * BigInt(BUDGET_WARNING_PERCENT)
        ? "warning"
        : "ok";
  return { percent, tone };
}
