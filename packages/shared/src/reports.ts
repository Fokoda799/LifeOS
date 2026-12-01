import { z } from "zod";
import { currencySchema } from "./common";
import { monthSchema } from "./budgets";
import { minorUnitsSchema } from "./money";
import { transactionDateSchema } from "./transactions";

export const MAX_REPORT_MONTHS = 24;
export const DEFAULT_REPORT_MONTHS = 12;

export const monthlyReportQuerySchema = z.object({
  /** The last month of the window. Defaults to the current month. */
  to: monthSchema.optional(),
  months: z.coerce.number().int().min(1).max(MAX_REPORT_MONTHS).default(DEFAULT_REPORT_MONTHS),
});
export type MonthlyReportQuery = z.output<typeof monthlyReportQuerySchema>;

export const monthlyReportSchema = z.object({
  /**
   * One row per month for each currency that has income or expenses in the window (months
   * without any are zero), oldest first within a currency. Transfers are not counted.
   */
  months: z.array(
    z.object({
      month: monthSchema,
      currency: currencySchema,
      income: minorUnitsSchema,
      expense: minorUnitsSchema,
      /** income minus expense. May be negative. */
      net: minorUnitsSchema,
    }),
  ),
});
export type MonthlyReport = z.infer<typeof monthlyReportSchema>;

export const categoryReportQuerySchema = z
  .object({
    from: transactionDateSchema.optional(),
    to: transactionDateSchema.optional(),
    type: z.enum(["income", "expense"]).default("expense"),
  })
  .refine((v) => !v.from || !v.to || v.from <= v.to, {
    message: "`from` must not be after `to`",
    path: ["to"],
  });
export type CategoryReportQuery = z.output<typeof categoryReportQuerySchema>;

export const categoryReportSchema = z.object({
  /** Totals per category and currency, largest first within each currency. */
  items: z.array(
    z.object({
      /** null = without a category. */
      categoryId: z.string().nullable(),
      currency: currencySchema,
      total: minorUnitsSchema,
    }),
  ),
});
export type CategoryReport = z.infer<typeof categoryReportSchema>;
