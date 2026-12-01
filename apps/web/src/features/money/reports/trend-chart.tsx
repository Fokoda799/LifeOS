"use client";

import type { MonthlyReport } from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
import { Amount, useFormatAmount } from "@/features/money/shared/amount";

const WIDTH = 640;
const HEIGHT = 240;
const TOP = 12;
const BOTTOM = 28;
const GAP = 6;

type Row = MonthlyReport["months"][number];

/**
 * Income and expense bars per month for one currency, plus a table with the same numbers for
 * screen readers. The chart reads left to right in every language, like a timeline.
 */
export function TrendChart({ rows, currency }: { rows: Row[]; currency: string }) {
  const t = useTranslations("Money.reports");
  const locale = useLocale();
  const format = useFormatAmount();

  const monthName = (month: string) =>
    new Intl.DateTimeFormat(`${locale}-u-nu-latn`, { month: "short", timeZone: "UTC" }).format(
      new Date(`${month}-01T00:00:00Z`),
    );

  const values = rows.flatMap((r) => [Number(r.income), Number(r.expense)]);
  const max = Math.max(...values, 1);
  const plotHeight = HEIGHT - TOP - BOTTOM;
  const slot = WIDTH / rows.length;
  const barWidth = Math.max((slot - GAP * 3) / 2, 2);
  const barHeight = (v: string) => (Number(v) / max) * plotHeight;

  const count = BigInt(rows.length);
  const average = (key: "income" | "expense") =>
    (rows.reduce((sum, r) => sum + BigInt(r[key]), BigInt(0)) / count).toString();

  return (
    <div className="grid gap-4">
      <div dir="ltr">
        <svg
          viewBox={`0 0 ${WIDTH} ${HEIGHT}`}
          role="img"
          aria-label={t("trendLabel", { currency })}
          className="h-auto w-full"
        >
          <line
            x1={0}
            x2={WIDTH}
            y1={HEIGHT - BOTTOM}
            y2={HEIGHT - BOTTOM}
            className="stroke-border"
            strokeWidth={2}
          />
          {rows.map((row, i) => {
            const x = i * slot + GAP * 1.5;
            const income = barHeight(row.income);
            const expense = barHeight(row.expense);
            return (
              <g key={row.month}>
                <title>
                  {`${monthName(row.month)} ${row.month.slice(0, 4)}: ${t("legendIncome")} ${format(row.income, currency)}, ${t("legendExpense")} ${format(row.expense, currency)}`}
                </title>
                <rect
                  x={x}
                  y={HEIGHT - BOTTOM - income}
                  width={barWidth}
                  height={income}
                  rx={4}
                  className="fill-income"
                />
                <rect
                  x={x + barWidth + GAP / 2}
                  y={HEIGHT - BOTTOM - expense}
                  width={barWidth}
                  height={expense}
                  rx={4}
                  className="fill-expense"
                />
                <text
                  x={i * slot + slot / 2}
                  y={HEIGHT - 8}
                  textAnchor="middle"
                  className="fill-muted-foreground text-[11px] font-bold"
                >
                  {monthName(row.month)}
                </text>
              </g>
            );
          })}
        </svg>
      </div>

      <ul className="flex flex-wrap gap-x-5 gap-y-1 text-sm font-bold">
        <li className="flex items-center gap-2">
          <span aria-hidden className="size-3 rounded-sm bg-income" />
          {t("legendIncome")}
        </li>
        <li className="flex items-center gap-2">
          <span aria-hidden className="size-3 rounded-sm bg-expense" />
          {t("legendExpense")}
        </li>
      </ul>

      <dl className="grid gap-3 sm:grid-cols-2">
        <div className="grid gap-1">
          <dt className="text-sm font-bold text-muted-foreground">{t("averageIncome")}</dt>
          <dd className="text-xl font-extrabold text-income">
            <Amount minor={average("income")} currency={currency} />
          </dd>
        </div>
        <div className="grid gap-1">
          <dt className="text-sm font-bold text-muted-foreground">{t("averageExpense")}</dt>
          <dd className="text-xl font-extrabold text-expense">
            <Amount minor={average("expense")} currency={currency} />
          </dd>
        </div>
      </dl>

      <table className="sr-only">
        <caption>{t("trendLabel", { currency })}</caption>
        <thead>
          <tr>
            <th scope="col">{t("tableMonth")}</th>
            <th scope="col">{t("legendIncome")}</th>
            <th scope="col">{t("legendExpense")}</th>
            <th scope="col">{t("tableNet")}</th>
          </tr>
        </thead>
        <tbody>
          {rows.map((row) => (
            <tr key={row.month}>
              <th scope="row">{`${monthName(row.month)} ${row.month.slice(0, 4)}`}</th>
              <td>{format(row.income, currency)}</td>
              <td>{format(row.expense, currency)}</td>
              <td>{format(row.net, currency)}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}
