"use client";

import { budgetProgress, type Budget, type BudgetTone, type Category } from "@lifeos/shared";
import {
  CircleAlert,
  CircleCheck,
  EllipsisVertical,
  Pencil,
  Trash2,
  TriangleAlert,
  Wallet,
} from "lucide-react";
import { useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { Amount, useFormatAmount } from "@/features/money/shared/amount";
import { ProgressRing } from "@/features/money/shared/progress-ring";
import { cn } from "@/lib/utils";

const statusStyle: Record<BudgetTone, { icon: typeof CircleCheck; text: string }> = {
  ok: { icon: CircleCheck, text: "text-money" },
  warning: { icon: TriangleAlert, text: "text-warning" },
  over: { icon: CircleAlert, text: "text-expense" },
};

export function BudgetCard({
  budget,
  category,
  onEdit,
  onRemove,
}: {
  budget: Budget;
  category: Category | undefined;
  onEdit: () => void;
  onRemove: () => void;
}) {
  const t = useTranslations("Money.budgets");
  const nameOf = useCategoryName();
  const format = useFormatAmount();
  const overall = budget.categoryId === null;

  const name = overall ? t("overall") : category ? nameOf(category) : t("overall");
  const { percent, tone } = budgetProgress(budget.spent, budget.amount);
  const { icon: StatusIcon, text } = statusStyle[tone];

  return (
    <article
      className={cn(
        "grid gap-4 rounded-3xl border-2 border-border bg-card p-5",
        overall && "sm:col-span-2",
      )}
    >
      <div className="flex items-center gap-4">
        <ProgressRing
          percent={percent}
          tone={tone}
          label={t("ringLabel", { percent })}
          size={overall ? 96 : 84}
        >
          {percent}%
        </ProgressRing>

        <div className="min-w-0 flex-1 grid gap-1">
          <div className="flex items-center gap-2">
            {overall ? (
              <span className="grid size-8 shrink-0 place-items-center rounded-lg bg-money/15 text-money">
                <Wallet aria-hidden className="size-4" />
              </span>
            ) : (
              category && (
                <CategoryBadge
                  icon={category.icon}
                  color={category.color}
                  className="size-8 rounded-lg"
                />
              )
            )}
            <h3 dir="auto" className="truncate text-lg font-extrabold">
              {name}
            </h3>
          </div>
          <p className="text-sm text-muted-foreground">
            {t("spentOf", {
              spent: format(budget.spent, budget.currency),
              limit: format(budget.amount, budget.currency),
            })}
          </p>
          <p className={cn("flex items-center gap-1.5 text-sm font-bold", text)}>
            <StatusIcon aria-hidden className="size-4" />
            {budget.remaining.startsWith("-")
              ? t("over", { amount: format(budget.remaining.slice(1), budget.currency) })
              : t("left", { amount: format(budget.remaining, budget.currency) })}
            <span className="sr-only">· {t(`status.${tone}`)}</span>
          </p>
        </div>

        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button variant="ghost" size="icon-sm" aria-label={t("actionsFor", { name })}>
              <EllipsisVertical aria-hidden />
            </Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end">
            <DropdownMenuItem onSelect={onEdit}>
              <Pencil aria-hidden />
              {t("edit")}
            </DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem
              onSelect={onRemove}
              className="text-destructive focus:text-destructive"
            >
              <Trash2 aria-hidden />
              {t("remove")}
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
      <p className="sr-only">
        <Amount minor={budget.amount} currency={budget.currency} />
      </p>
    </article>
  );
}
