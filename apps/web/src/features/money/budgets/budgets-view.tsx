"use client";

import type { Budget } from "@lifeos/shared";
import { PiggyBank, Plus } from "lucide-react";
import { useTranslations } from "next-intl";
import { useMemo, useState } from "react";
import { Button } from "@/components/ui/button";
import { useMe } from "@/features/auth/use-auth";
import { useCategories } from "@/features/money/categories/use-categories";
import { MonthSwitcher } from "@/features/money/transactions/month-switcher";
import { currentPeriod, periodMonth, type Period } from "@/features/money/transactions/period";
import { BudgetCard } from "./budget-card";
import { BudgetDialog } from "./budget-dialog";
import { BudgetHistorySection } from "./budget-history";
import { DeleteBudgetDialog } from "./delete-budget-dialog";
import { useBudgetHistory, useBudgets } from "./use-budgets";

export function BudgetsView() {
  const t = useTranslations("Money.budgets");
  const tc = useTranslations("Common");
  const { data: user } = useMe();

  const currentMonth = useMemo(() => currentPeriod(), []);
  const [period, setPeriod] = useState<Period>(currentMonth);
  const month = periodMonth(period);

  const budgetsQuery = useBudgets(month);
  const historyQuery = useBudgetHistory(month);
  const categoriesQuery = useCategories();
  const { data, isPending, isError, refetch } = budgetsQuery;

  // null = closed, {} = add, { budget } = edit
  const [dialog, setDialog] = useState<{ budget?: Budget } | null>(null);
  const [removing, setRemoving] = useState<Budget | null>(null);

  const categories = useMemo(() => categoriesQuery.data?.categories ?? [], [categoriesQuery.data]);
  const categoryById = useMemo(() => new Map(categories.map((c) => [c.id, c])), [categories]);
  const expenseCategories = categories.filter((c) => c.kind === "expense" && c.archivedAt === null);

  return (
    <div className="mx-auto grid max-w-4xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button onClick={() => setDialog({})}>
          <Plus aria-hidden />
          {t("add")}
        </Button>
      </div>

      <MonthSwitcher
        period={period}
        onChange={(p) => p && setPeriod(p)}
        currentMonth={currentMonth}
        allowAllTime={false}
      />

      {isPending && <p className="text-muted-foreground">{tc("loading")}</p>}

      {isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {data && data.budgets.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <PiggyBank aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {data && data.budgets.length > 0 && (
        <div className="grid gap-4 sm:grid-cols-2">
          {data.budgets.map((budget) => (
            <BudgetCard
              key={budget.id}
              budget={budget}
              category={budget.categoryId ? categoryById.get(budget.categoryId) : undefined}
              onEdit={() => setDialog({ budget })}
              onRemove={() => setRemoving(budget)}
            />
          ))}
        </div>
      )}

      <BudgetHistorySection months={historyQuery.data?.months ?? []} />

      <BudgetDialog
        open={dialog !== null}
        budget={dialog?.budget}
        month={month}
        categories={expenseCategories}
        defaultCurrency={user?.currency ?? "MAD"}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteBudgetDialog
        budget={removing}
        month={month}
        onOpenChange={(open) => !open && setRemoving(null)}
      />
    </div>
  );
}
