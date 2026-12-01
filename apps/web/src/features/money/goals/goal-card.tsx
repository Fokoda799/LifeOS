"use client";

import { goalProgress, monthlyNeeded, type Goal } from "@lifeos/shared";
import {
  Archive,
  ArchiveRestore,
  CircleCheck,
  EllipsisVertical,
  History,
  Minus,
  Pencil,
  Plus,
  Trash2,
} from "lucide-react";
import { useLocale, useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useFormatAmount } from "@/features/money/shared/amount";
import { ProgressRing } from "@/features/money/shared/progress-ring";
import { dayLabel } from "@/features/money/transactions/period";
import { localDay } from "@/features/money/transactions/transaction-helpers";
import { cn } from "@/lib/utils";

export function GoalCard({
  goal,
  onDeposit,
  onWithdraw,
  onHistory,
  onEdit,
  onToggleArchive,
  onDelete,
}: {
  goal: Goal;
  onDeposit: () => void;
  onWithdraw: () => void;
  onHistory: () => void;
  onEdit: () => void;
  onToggleArchive: () => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Money.goals");
  const format = useFormatAmount();
  const locale = useLocale();

  const archived = goal.archivedAt !== null;
  const { percent, reached } = goalProgress(goal.saved, goal.targetAmount);
  const left = (BigInt(goal.targetAmount) - BigInt(goal.saved)).toString();
  const perMonth = monthlyNeeded(goal.saved, goal.targetAmount, goal.deadline, localDay());
  const overdue = !reached && goal.deadline !== null && goal.deadline < localDay();

  return (
    <article
      className={cn(
        "grid gap-4 rounded-3xl border-2 border-border bg-card p-5",
        archived && "opacity-75",
      )}
    >
      <div className="flex items-start gap-4">
        <ProgressRing percent={percent} tone="ok" label={t("ringLabel", { percent })} size={84}>
          {percent}%
        </ProgressRing>

        <div className="grid min-w-0 flex-1 gap-1">
          <div className="flex items-center gap-2">
            <CategoryBadge icon={goal.icon} color={goal.color} className="size-8 rounded-lg" />
            <h3 dir="auto" className="truncate text-lg font-extrabold">
              {goal.name}
            </h3>
          </div>
          <p className="text-sm text-muted-foreground">
            {t("savedOf", {
              saved: format(goal.saved, goal.currency),
              target: format(goal.targetAmount, goal.currency),
            })}
          </p>
          {reached ? (
            <p className="flex items-center gap-1.5 text-sm font-bold text-money">
              <CircleCheck aria-hidden className="size-4" />
              {t("reached")}
            </p>
          ) : (
            <p className="text-sm font-bold">
              {t("toGo", { amount: format(left, goal.currency) })}
            </p>
          )}
          {goal.deadline && (
            <p
              className={cn(
                "text-sm",
                overdue ? "font-bold text-warning" : "text-muted-foreground",
              )}
            >
              {overdue
                ? t("overdue", { date: dayLabel(goal.deadline, locale) })
                : t("by", { date: dayLabel(goal.deadline, locale) })}
              {perMonth && ` · ${t("perMonth", { amount: format(perMonth, goal.currency) })}`}
            </p>
          )}
          {archived && <p className="text-sm font-bold text-muted-foreground">{t("archived")}</p>}
        </div>

        <DropdownMenu>
          <DropdownMenuTrigger asChild>
            <Button
              variant="ghost"
              size="icon-sm"
              aria-label={t("actionsFor", { name: goal.name })}
            >
              <EllipsisVertical aria-hidden />
            </Button>
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end">
            {!archived && BigInt(goal.saved) > BigInt(0) && (
              <DropdownMenuItem onSelect={onWithdraw}>
                <Minus aria-hidden />
                {t("withdraw")}
              </DropdownMenuItem>
            )}
            <DropdownMenuItem onSelect={onHistory}>
              <History aria-hidden />
              {t("history")}
            </DropdownMenuItem>
            <DropdownMenuItem onSelect={onEdit}>
              <Pencil aria-hidden />
              {t("edit")}
            </DropdownMenuItem>
            <DropdownMenuItem onSelect={onToggleArchive}>
              {archived ? <ArchiveRestore aria-hidden /> : <Archive aria-hidden />}
              {archived ? t("restore") : t("archive")}
            </DropdownMenuItem>
            <DropdownMenuSeparator />
            <DropdownMenuItem
              onSelect={onDelete}
              className="text-destructive focus:text-destructive"
            >
              <Trash2 aria-hidden />
              {t("delete")}
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>

      {!archived && (
        <Button onClick={onDeposit} className="justify-self-start">
          <Plus aria-hidden />
          {t("deposit")}
        </Button>
      )}
    </article>
  );
}
