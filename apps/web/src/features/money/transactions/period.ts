/** A calendar month. `month` is 0-11, like Date. */
export type Period = { year: number; month: number };

export function currentPeriod(now = new Date()): Period {
  return { year: now.getFullYear(), month: now.getMonth() };
}

export function shiftPeriod({ year, month }: Period, by: number): Period {
  const d = new Date(Date.UTC(year, month + by, 1));
  return { year: d.getUTCFullYear(), month: d.getUTCMonth() };
}

const pad = (n: number) => String(n).padStart(2, "0");

/** First and last day of the month as "YYYY-MM-DD", the format the API filters by. */
export function periodBounds({ year, month }: Period): { from: string; to: string } {
  const lastDay = new Date(Date.UTC(year, month + 1, 0)).getUTCDate();
  return {
    from: `${year}-${pad(month + 1)}-01`,
    to: `${year}-${pad(month + 1)}-${pad(lastDay)}`,
  };
}

/** "YYYY-MM", the format the budgets API uses. */
export function periodMonth({ year, month }: Period): string {
  return `${year}-${String(month + 1).padStart(2, "0")}`;
}

/** "November 2026" in the viewer's language. `month` is "YYYY-MM". */
export function monthLabel(month: string, locale: string): string {
  const [year, m] = month.split("-").map(Number);
  return new Intl.DateTimeFormat(`${locale}-u-nu-latn`, {
    month: "long",
    year: "numeric",
    timeZone: "UTC",
  }).format(new Date(Date.UTC(year, m - 1, 1)));
}

/** "5 Dec 2026" in the viewer's language. `day` is "YYYY-MM-DD". */
export function dayLabel(day: string, locale: string): string {
  return new Intl.DateTimeFormat(`${locale}-u-nu-latn`, {
    day: "numeric",
    month: "short",
    year: "numeric",
    timeZone: "UTC",
  }).format(new Date(`${day}T00:00:00Z`));
}
