"use client";

import { budgetProgress, type BudgetHistory } from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
import { useFormatAmount } from "@/features/money/shared/amount";
import { monthLabel } from "@/features/money/transactions/period";
import { cn } from "@/lib/utils";

const barColor = { ok: "bg-money", warning: "bg-warning", over: "bg-expense" } as const;

/** What each of the last months allowed, what was spent and what was left. Newest first. */
export function BudgetHistorySection({ months }: { months: BudgetHistory["months"] }) {
  const t = useTranslations("Money.budgets");
  const locale = useLocale();
  const format = useFormatAmount();
  if (months.length === 0) return null;

  const showCurrency = new Set(months.map((m) => m.currency)).size > 1;
  const rows = [...months].reverse();

  return (
    <section className="grid gap-3">
      <div>
        <h2 className="text-xl">{t("historyTitle")}</h2>
        <p className="text-sm text-muted-foreground">{t("historyDescription")}</p>
      </div>
      <ul className="grid gap-3">
        {rows.map((m) => {
          const { percent, tone } = budgetProgress(m.spent, m.limit);
          const isOver = m.leftover.startsWith("-");
          return (
            <li
              key={`${m.month}-${m.currency}`}
              className="grid gap-2 rounded-2xl border-2 border-border bg-card p-4"
            >
              <div className="flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1">
                <p className="font-extrabold">
                  {monthLabel(m.month, locale)}
                  {showCurrency && (
                    <span className="ms-2 text-sm font-bold text-muted-foreground">
                      <bdi dir="ltr">{m.currency}</bdi>
                    </span>
                  )}
                </p>
                <p
                  className={cn(
                    "text-sm font-bold",
                    tone === "over" ? "text-expense" : "text-money",
                  )}
                >
                  {isOver
                    ? t("over", { amount: format(m.leftover.slice(1), m.currency) })
                    : t("left", { amount: format(m.leftover, m.currency) })}
                </p>
              </div>
              <div
                role="progressbar"
                aria-valuemin={0}
                aria-valuemax={100}
                aria-valuenow={Math.min(percent, 100)}
                aria-label={t("ringLabel", { percent })}
                className="h-2.5 overflow-hidden rounded-full bg-border"
              >
                <div
                  className={cn("h-full rounded-full", barColor[tone])}
                  style={{ width: `${Math.min(percent, 100)}%` }}
                />
              </div>
              <p className="text-sm text-muted-foreground">
                {t("spentOf", {
                  spent: format(m.spent, m.currency),
                  limit: format(m.limit, m.currency),
                })}
              </p>
            </li>
          );
        })}
      </ul>
    </section>
  );
}
