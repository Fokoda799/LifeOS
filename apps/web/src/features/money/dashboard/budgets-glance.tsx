"use client";

import { budgetProgress, type Budget, type Category } from "@lifeos/shared";
import { Wallet } from "lucide-react";
import { useTranslations } from "next-intl";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { useFormatAmount } from "@/features/money/shared/amount";
import { ProgressRing } from "@/features/money/shared/progress-ring";
import { cn } from "@/lib/utils";

const MAX = 4;
const textTone = { ok: "text-money", warning: "text-warning", over: "text-expense" } as const;

/** The budgets closest to (or past) their limit, so trouble shows first. */
export function BudgetsGlance({
  budgets,
  categoryById,
}: {
  budgets: Budget[];
  categoryById: Map<string, Category>;
}) {
  const t = useTranslations("Money.budgets");
  const nameOf = useCategoryName();
  const format = useFormatAmount();

  const ranked = budgets
    .map((budget) => ({ budget, ...budgetProgress(budget.spent, budget.amount) }))
    .sort((a, b) => b.percent - a.percent)
    .slice(0, MAX);

  return (
    <ul className="grid gap-3 sm:grid-cols-2">
      {ranked.map(({ budget, percent, tone }) => {
        const category = budget.categoryId ? categoryById.get(budget.categoryId) : undefined;
        const name = category ? nameOf(category) : t("overall");
        const over = budget.remaining.startsWith("-");
        return (
          <li key={budget.id} className="flex items-center gap-3 rounded-2xl bg-muted/40 p-3">
            <ProgressRing
              percent={percent}
              tone={tone}
              label={t("ringLabel", { percent })}
              size={56}
              stroke={7}
              className="text-xs"
            >
              {percent}%
            </ProgressRing>
            <div className="min-w-0 flex-1">
              <p className="flex items-center gap-2">
                {category ? (
                  <CategoryBadge
                    icon={category.icon}
                    color={category.color}
                    className="size-6 rounded-md [&_svg]:size-3.5"
                  />
                ) : (
                  <Wallet aria-hidden className="size-4 text-money" />
                )}
                <span dir="auto" className="truncate font-bold">
                  {name}
                </span>
              </p>
              <p className={cn("text-sm font-bold", textTone[tone])}>
                {over
                  ? t("over", { amount: format(budget.remaining.slice(1), budget.currency) })
                  : t("left", { amount: format(budget.remaining, budget.currency) })}
                <span className="sr-only">· {t(`status.${tone}`)}</span>
              </p>
            </div>
          </li>
        );
      })}
    </ul>
  );
}
