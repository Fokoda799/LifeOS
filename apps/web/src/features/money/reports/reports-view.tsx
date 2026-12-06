"use client";

import { mergeCategories, mergeMonthly } from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
import { useMemo, useState } from "react";
import { Button } from "@/components/ui/button";
import { SpendingDonut } from "@/features/money/dashboard/spending-donut";
import { useCategories } from "@/features/money/categories/use-categories";
import { MonthSwitcher } from "@/features/money/transactions/month-switcher";
import {
  currentPeriod,
  monthLabel,
  periodBounds,
  periodMonth,
  type Period,
} from "@/features/money/transactions/period";
import { TransactionsSummaryCards } from "@/features/money/transactions/transactions-summary";
import { useTransactionsSummary } from "@/features/money/transactions/use-transactions";
import { RatesNote } from "@/features/money/rates/rates-note";
import { useConverter } from "@/features/money/rates/use-rates";
import { cn } from "@/lib/utils";
import { TrendChart } from "./trend-chart";
import { useCategoryReport, useMonthlyReport } from "./use-reports";

const TREND_MONTHS = 12;

function Section({
  title,
  description,
  children,
}: {
  title: string;
  description?: string;
  children: React.ReactNode;
}) {
  return (
    <section className="grid gap-4 rounded-3xl border-2 border-border bg-card p-5">
      <div>
        <h2 className="text-xl">{title}</h2>
        {description && <p className="text-sm text-muted-foreground">{description}</p>}
      </div>
      {children}
    </section>
  );
}

export function ReportsView() {
  const t = useTranslations("Money.reports");
  const tc = useTranslations("Common");
  const locale = useLocale();

  const currentMonth = useMemo(() => currentPeriod(), []);
  const [period, setPeriod] = useState<Period>(currentMonth);
  const [kind, setKind] = useState<"expense" | "income">("expense");

  const month = periodMonth(period);
  const bounds = useMemo(() => periodBounds(period), [period]);

  const summary = useTransactionsSummary(bounds);
  const trend = useMonthlyReport(month, TREND_MONTHS);
  const categoriesReport = useCategoryReport(kind, bounds.from, bounds.to);
  const categoriesQuery = useCategories();
  const converter = useConverter();
  const categoryById = useMemo(
    () => new Map((categoriesQuery.data?.categories ?? []).map((c) => [c.id, c])),
    [categoriesQuery.data],
  );

  const trendRows = useMemo(() => trend.data?.months ?? [], [trend.data]);
  const trendCurrencies = useMemo(() => {
    // With rates for every currency the trend is one chart in the main currency.
    const merged = converter ? mergeMonthly(trendRows, converter) : null;
    const rows = merged ?? trendRows;
    return [...new Set(rows.map((r) => r.currency))].map((currency) => ({
      currency,
      rows: rows.filter((r) => r.currency === currency),
    }));
  }, [trendRows, converter]);

  const rawItems = useMemo(() => categoriesReport.data?.items ?? [], [categoriesReport.data]);
  const items = useMemo(
    () => (converter ? mergeCategories(rawItems, converter) : null) ?? rawItems,
    [rawItems, converter],
  );
  const itemCurrencies = [...new Set(items.map((i) => i.currency))];

  return (
    <div className="mx-auto grid max-w-4xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("description")}</p>

      <MonthSwitcher
        period={period}
        onChange={(p) => p && setPeriod(p)}
        currentMonth={currentMonth}
        allowAllTime={false}
      />

      <Section title={t("summaryTitle", { month: monthLabel(month, locale) })}>
        {summary.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
        {summary.isError && (
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
        )}
        {summary.data &&
          (summary.data.totals.length > 0 ? (
            <TransactionsSummaryCards totals={summary.data.totals} />
          ) : (
            <p className="text-muted-foreground">{t("emptyMonth")}</p>
          ))}
      </Section>

      <Section
        title={t("categoriesTitle")}
        description={t("categoriesDescription", { month: monthLabel(month, locale) })}
      >
        <div
          role="group"
          aria-label={t("categoriesTitle")}
          className="grid grid-cols-2 gap-2 sm:max-w-xs"
        >
          {(["expense", "income"] as const).map((value) => (
            <Button
              key={value}
              type="button"
              variant="outline"
              aria-pressed={kind === value}
              onClick={() => setKind(value)}
              className={cn(kind === value && "border-primary bg-primary/10 text-primary")}
            >
              {t(value === "expense" ? "tabExpenses" : "tabIncome")}
            </Button>
          ))}
        </div>

        {categoriesReport.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
        {categoriesReport.isError && (
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
        )}
        {categoriesReport.data && itemCurrencies.length === 0 && (
          <p className="text-muted-foreground">
            {t(kind === "expense" ? "emptyExpenses" : "emptyIncome")}
          </p>
        )}
        <RatesNote currencies={rawItems.map((i) => i.currency)} converter={converter} />
        <div className="grid gap-6">
          {itemCurrencies.map((currency) => (
            <div key={currency} className="grid gap-3">
              {itemCurrencies.length > 1 && (
                <p className="font-extrabold">
                  <bdi dir="ltr">{currency}</bdi>
                </p>
              )}
              <SpendingDonut
                kind={kind}
                items={items.filter((i) => i.currency === currency)}
                currency={currency}
                categoryById={categoryById}
              />
            </div>
          ))}
        </div>
      </Section>

      <Section title={t("trendTitle")} description={t("trendDescription", { count: TREND_MONTHS })}>
        {trend.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
        {trend.isError && (
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
        )}
        {trend.data && trendCurrencies.length === 0 && (
          <p className="text-muted-foreground">{t("emptyTrend")}</p>
        )}
        <RatesNote currencies={trendRows.map((r) => r.currency)} converter={converter} />
        <div className="grid gap-8">
          {trendCurrencies.map(({ currency, rows }) => (
            <div key={currency} className="grid gap-3">
              {trendCurrencies.length > 1 && (
                <p className="font-extrabold">
                  <bdi dir="ltr">{currency}</bdi>
                </p>
              )}
              <TrendChart rows={rows} currency={currency} />
            </div>
          ))}
        </div>
      </Section>
    </div>
  );
}
