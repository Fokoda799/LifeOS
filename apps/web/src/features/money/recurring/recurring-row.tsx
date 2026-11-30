"use client";

import type { Account, Category, Recurring } from "@lifeos/shared";
import {
  ArrowLeftRight,
  EllipsisVertical,
  Pause,
  Pencil,
  Play,
  Trash2,
  TriangleAlert,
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
import { useCategoryName } from "@/features/money/categories/use-categories";
import { Amount } from "@/features/money/shared/amount";
import { dayLabel } from "@/features/money/transactions/period";
import { cn } from "@/lib/utils";

export function RecurringRow({
  rule,
  account,
  toAccount,
  category,
  onEdit,
  onTogglePause,
  onDelete,
}: {
  rule: Recurring;
  account: Account | undefined;
  toAccount: Account | undefined;
  category: Category | undefined;
  onEdit: () => void;
  onTogglePause: () => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Money.recurring");
  const tt = useTranslations("Money.transactions");
  const nameOf = useCategoryName();
  const locale = useLocale();
  const isTransfer = rule.type === "transfer";

  const title = isTransfer
    ? tt("transferTitle")
    : category
      ? nameOf(category)
      : tt("uncategorized");
  const subtitle = isTransfer
    ? tt("transferRoute", { from: account?.name ?? "", to: toAccount?.name ?? "" })
    : [account?.name, rule.note].filter(Boolean).join(" · ");

  const ended = !rule.paused && rule.nextRunOn === null;
  // Due runs wait while an account or category is archived.
  const onHold =
    !rule.paused &&
    !ended &&
    (account?.archivedAt != null || toAccount?.archivedAt != null || category?.archivedAt != null);

  return (
    <li
      className={cn(
        "flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-3",
        (rule.paused || ended) && "opacity-75",
      )}
    >
      {isTransfer ? (
        <span className="grid size-11 shrink-0 place-items-center rounded-2xl bg-muted text-muted-foreground">
          <ArrowLeftRight aria-hidden className="size-5 rtl:-scale-x-100" />
        </span>
      ) : (
        <CategoryBadge icon={category?.icon ?? "tag"} color={category?.color ?? "slate"} />
      )}

      <div className="min-w-0 flex-1">
        <p dir="auto" className="truncate font-extrabold">
          {title}
        </p>
        <p dir="auto" className="truncate text-sm text-muted-foreground">
          {subtitle}
        </p>
        <p className="text-sm text-muted-foreground">
          {t(`every.${rule.frequency}`, { interval: rule.interval })}
          {" · "}
          {rule.paused
            ? t("statusPaused")
            : ended
              ? t("statusEnded")
              : t("next", { date: dayLabel(rule.nextRunOn!, locale) })}
        </p>
        {onHold && (
          <p className="mt-1 flex items-center gap-1.5 text-sm font-bold text-warning">
            <TriangleAlert aria-hidden className="size-4 shrink-0" />
            {t("onHold")}
          </p>
        )}
      </div>

      <p
        className={cn(
          "shrink-0 text-lg font-extrabold",
          rule.type === "income" && "text-income",
          rule.type === "expense" && "text-expense",
        )}
      >
        <Amount
          minor={rule.type === "expense" ? `-${rule.amount}` : rule.amount}
          currency={rule.currency}
        />
      </p>

      <DropdownMenu>
        <DropdownMenuTrigger asChild>
          <Button variant="ghost" size="icon-sm" aria-label={t("actionsFor", { name: title })}>
            <EllipsisVertical aria-hidden />
          </Button>
        </DropdownMenuTrigger>
        <DropdownMenuContent align="end">
          <DropdownMenuItem onSelect={onEdit}>
            <Pencil aria-hidden />
            {t("edit")}
          </DropdownMenuItem>
          {!ended && (
            <DropdownMenuItem onSelect={onTogglePause}>
              {rule.paused ? <Play aria-hidden /> : <Pause aria-hidden />}
              {rule.paused ? t("resume") : t("pause")}
            </DropdownMenuItem>
          )}
          <DropdownMenuSeparator />
          <DropdownMenuItem onSelect={onDelete} className="text-destructive focus:text-destructive">
            <Trash2 aria-hidden />
            {t("delete")}
          </DropdownMenuItem>
        </DropdownMenuContent>
      </DropdownMenu>
    </li>
  );
}
