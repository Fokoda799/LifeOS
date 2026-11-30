"use client";

import type { Account, Category, Transaction } from "@lifeos/shared";
import { ArrowLeftRight } from "lucide-react";
import { useLocale, useTranslations } from "next-intl";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { Amount } from "@/features/money/shared/amount";
import { cn } from "@/lib/utils";

/** A compact, read-only list. Editing happens on the Transactions page. */
export function RecentTransactions({
  transactions,
  accountById,
  categoryById,
}: {
  transactions: Transaction[];
  accountById: Map<string, Account>;
  categoryById: Map<string, Category>;
}) {
  const t = useTranslations("Money.transactions");
  const nameOf = useCategoryName();
  const locale = useLocale();
  const dayFormat = new Intl.DateTimeFormat(`${locale}-u-nu-latn`, {
    day: "numeric",
    month: "short",
    timeZone: "UTC",
  });

  return (
    <ul className="grid gap-1">
      {transactions.map((tx) => {
        const category = tx.categoryId ? categoryById.get(tx.categoryId) : undefined;
        const isTransfer = tx.type === "transfer";
        const title = isTransfer
          ? t("transferTitle")
          : category
            ? nameOf(category)
            : t("uncategorized");
        const account = accountById.get(tx.accountId);
        const subtitle = isTransfer
          ? t("transferRoute", {
              from: account?.name ?? "",
              to: (tx.toAccountId && accountById.get(tx.toAccountId)?.name) || "",
            })
          : [account?.name, tx.note].filter(Boolean).join(" · ");
        const sign = tx.type === "expense" ? "-" : "";

        return (
          <li key={tx.id} className="flex items-center gap-3 rounded-2xl p-2">
            {isTransfer ? (
              <span className="grid size-11 shrink-0 place-items-center rounded-2xl bg-muted text-muted-foreground">
                <ArrowLeftRight aria-hidden className="size-5 rtl:-scale-x-100" />
              </span>
            ) : (
              <CategoryBadge icon={category?.icon ?? "tag"} color={category?.color ?? "slate"} />
            )}
            <div className="min-w-0 flex-1">
              <p dir="auto" className="truncate font-bold">
                {title}
              </p>
              <p dir="auto" className="truncate text-sm text-muted-foreground">
                {subtitle}
              </p>
            </div>
            <div className="grid justify-items-end">
              <Amount
                minor={`${sign}${tx.amount}`}
                currency={tx.currency}
                className={cn(
                  "font-extrabold",
                  tx.type === "income" && "text-income",
                  tx.type === "expense" && "text-expense",
                )}
              />
              <span className="text-xs text-muted-foreground">
                {dayFormat.format(new Date(`${tx.date}T00:00:00Z`))}
              </span>
            </div>
          </li>
        );
      })}
    </ul>
  );
}
