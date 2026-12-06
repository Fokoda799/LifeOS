"use client";

import { sumByCurrency, totalInBase } from "@lifeos/shared";
import { ArrowRight, Wallet } from "lucide-react";
import { useLocale, useTranslations } from "next-intl";
import { useEffect, useMemo } from "react";
import { Button } from "@/components/ui/button";
import { useAccounts } from "@/features/money/accounts/use-accounts";
import { useBudgets } from "@/features/money/budgets/use-budgets";
import { useCategories } from "@/features/money/categories/use-categories";
import { useRunDueRecurring } from "@/features/money/recurring/use-recurring";
import { RatesNote } from "@/features/money/rates/rates-note";
import { useConverter } from "@/features/money/rates/use-rates";
import { Amount } from "@/features/money/shared/amount";
import {
  currentPeriod,
  monthLabel,
  periodBounds,
  periodMonth,
} from "@/features/money/transactions/period";
import { TransactionsSummaryCards } from "@/features/money/transactions/transactions-summary";
import {
  useRecentTransactions,
  useSpendingBreakdown,
  useTransactionsSummary,
} from "@/features/money/transactions/use-transactions";
import { Link } from "@/i18n/navigation";
import { BudgetsGlance } from "./budgets-glance";
import { RecentTransactions } from "./recent-transactions";
import { SpendingDonut } from "./spending-donut";

function Section({
  title,
  href,
  linkLabel,
  children,
}: {
  title: string;
  href?: string;
  linkLabel?: string;
  children: React.ReactNode;
}) {
  return (
    <section className="grid gap-4 rounded-3xl border-2 border-border bg-card p-5">
      <div className="flex items-center justify-between gap-3">
        <h2 className="text-xl">{title}</h2>
        {href && linkLabel && (
          <Button asChild variant="ghost" size="sm">
            <Link href={href}>
              {linkLabel}
              <ArrowRight aria-hidden className="rtl:-scale-x-100" />
            </Link>
          </Button>
        )}
      </div>
      {children}
    </section>
  );
}

export function DashboardView() {
  const t = useTranslations("Money.dashboard");
  const tc = useTranslations("Common");
  const locale = useLocale();

  const period = useMemo(() => currentPeriod(), []);
  const filters = useMemo(() => periodBounds(period), [period]);
  const month = periodMonth(period);

  const accountsQuery = useAccounts();
  const categoriesQuery = useCategories();
  const summary = useTransactionsSummary(filters);
  const spending = useSpendingBreakdown(filters);
  const budgets = useBudgets(month);
  const converter = useConverter();
  const recent = useRecentTransactions(5);

  // Create recurring transactions that came due since the last visit.
  const { mutate: runDue } = useRunDueRecurring();
  useEffect(() => runDue(), [runDue]);

  const accounts = useMemo(() => accountsQuery.data?.accounts ?? [], [accountsQuery.data]);
  const active = useMemo(() => accounts.filter((a) => a.archivedAt === null), [accounts]);
  const accountById = useMemo(() => new Map(accounts.map((a) => [a.id, a])), [accounts]);
  const categoryById = useMemo(
    () => new Map((categoriesQuery.data?.categories ?? []).map((c) => [c.id, c])),
    [categoriesQuery.data],
  );
  const balances = useMemo(
    () => sumByCurrency(active.map((a) => ({ currency: a.currency, amount: a.balance }))),
    [active],
  );

  // One total in the main currency when every currency has a rate; the breakdown stays below.
  const combined =
    converter && balances.length > 1 && balances.every((b) => converter.can(b.currency))
      ? totalInBase(
          balances.map((b) => ({ currency: b.currency, amount: b.total })),
          converter,
        ).total
      : null;

  if (accountsQuery.isPending) return <p className="text-muted-foreground">{tc("loading")}</p>;
  if (accountsQuery.isError) {
    return (
      <div className="flex flex-wrap items-center gap-3">
        <p role="alert" className="text-destructive">
          {t("errorLoad")}
        </p>
        <Button variant="outline" size="sm" onClick={() => accountsQuery.refetch()}>
          {tc("retry")}
        </Button>
      </div>
    );
  }

  if (active.length === 0) {
    return (
      <section className="mx-auto grid max-w-xl justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
        <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
          <Wallet aria-hidden className="size-6" />
        </span>
        <h2 className="text-xl">{t("emptyTitle")}</h2>
        <p className="text-muted-foreground">{t("emptyDescription")}</p>
        <Button asChild>
          <Link href="/money/accounts">{t("emptyAction")}</Link>
        </Button>
      </section>
    );
  }

  const expenseItems = spending.data?.items ?? [];
  const spendingCurrencies = [...new Set(expenseItems.map((i) => i.currency))];

  return (
    <div className="mx-auto grid max-w-4xl gap-6">
      <section aria-label={t("balanceTitle")} className="grid gap-3">
        <div className="grid gap-4 rounded-3xl border-2 border-money bg-card p-6">
          <p className="text-sm font-bold text-muted-foreground">{t("balanceTitle")}</p>
          {combined !== null && converter ? (
            <Amount
              minor={combined}
              currency={converter.base}
              className="text-4xl font-extrabold"
            />
          ) : null}
          <div
            className={
              combined !== null
                ? "flex flex-wrap items-baseline gap-x-5 gap-y-1 text-muted-foreground"
                : "flex flex-wrap items-baseline gap-x-6 gap-y-2"
            }
          >
            {balances.map((b) => (
              <Amount
                key={b.currency}
                minor={b.total}
                currency={b.currency}
                className={combined !== null ? "text-base font-bold" : "text-4xl font-extrabold"}
              />
            ))}
          </div>
          <RatesNote currencies={balances.map((b) => b.currency)} converter={converter} />
          <p className="text-sm text-muted-foreground">
            {t("acrossAccounts", { count: active.length })}
          </p>
        </div>
      </section>

      <Section
        title={t("monthTitle", { month: monthLabel(month, locale) })}
        href="/money/transactions"
        linkLabel={t("seeTransactions")}
      >
        {summary.data && summary.data.totals.length > 0 ? (
          <TransactionsSummaryCards totals={summary.data.totals} />
        ) : (
          <p className="text-muted-foreground">
            {summary.isError ? t("errorLoad") : t("monthEmpty")}
          </p>
        )}
      </Section>

      {spendingCurrencies.length > 0 && (
        <Section title={t("spendingTitle")}>
          <div className="grid gap-6">
            {spendingCurrencies.map((currency) => (
              <div key={currency} className="grid gap-3">
                {spendingCurrencies.length > 1 && (
                  <p className="font-extrabold">
                    <bdi dir="ltr">{currency}</bdi>
                  </p>
                )}
                <SpendingDonut
                  items={expenseItems.filter((i) => i.currency === currency)}
                  currency={currency}
                  categoryById={categoryById}
                />
              </div>
            ))}
          </div>
        </Section>
      )}

      {budgets.data && budgets.data.budgets.length > 0 && (
        <Section title={t("budgetsTitle")} href="/money/budgets" linkLabel={t("seeBudgets")}>
          <BudgetsGlance budgets={budgets.data.budgets} categoryById={categoryById} />
        </Section>
      )}

      <Section title={t("recentTitle")} href="/money/transactions" linkLabel={t("seeAll")}>
        {recent.data && recent.data.transactions.length > 0 ? (
          <RecentTransactions
            transactions={recent.data.transactions}
            accountById={accountById}
            categoryById={categoryById}
          />
        ) : (
          <p className="text-muted-foreground">
            {recent.isError ? t("errorLoad") : t("recentEmpty")}
          </p>
        )}
      </Section>
    </div>
  );
}
