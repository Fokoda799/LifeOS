import { z } from "zod";
import { currencySchema } from "./common";
import { currencyDigits } from "./money-units";
import type { MinorUnits } from "./money";
import type { MonthlyReport, CategoryReport } from "./reports";

/** Rates are decimals with up to 9 places, stored as whole numbers scaled by 10^9. */
export const RATE_DECIMALS = 9;
export const RATE_SCALE = 10n ** BigInt(RATE_DECIMALS);
export const MAX_RATES_PER_USER = 50;

/** "10.8" = 1 unit of the currency is worth 10.8 units of your main currency. Greater than zero. */
export const rateSchema = z
  .string()
  .regex(/^\d{1,9}(\.\d{1,9})?$/, "Use a number such as 10.8")
  .refine((v) => /[1-9]/.test(v), "The rate must be greater than zero");
export type Rate = z.infer<typeof rateSchema>;

export const exchangeRateSchema = z.object({
  currency: currencySchema,
  rate: rateSchema,
  updatedAt: z.iso.datetime(),
});
export type ExchangeRate = z.infer<typeof exchangeRateSchema>;

export const ratesResponseSchema = z.object({
  /** The user's main currency: every rate converts into it. */
  base: currencySchema,
  rates: z.array(exchangeRateSchema),
  /** Other currencies the user has accounts or goals in, so the page can ask for their rates. */
  used: z.array(currencySchema),
});
export type RatesResponse = z.infer<typeof ratesResponseSchema>;

export const setRateSchema = z.strictObject({ rate: rateSchema });
export type SetRateInput = z.input<typeof setRateSchema>;

/** Text typed by a user ("10,8", "٢٫٥") -> a valid rate string, or null. */
export function parseRate(input: string): Rate | null {
  const s = input
    .replace(/[٠-٩۰-۹]/g, (d) => String(d.charCodeAt(0) & 0xf))
    .replace(/[٫,]/g, ".")
    .replace(/\s/g, "");
  const trimmed = s.replace(/^0+(?=\d)/, "");
  return rateSchema.safeParse(trimmed).success ? trimmed : null;
}

export function rateToScaled(rate: Rate): bigint {
  const [int, frac = ""] = rate.split(".");
  return BigInt(`${int}${frac.padEnd(RATE_DECIMALS, "0")}`);
}

export function scaledToRate(scaled: bigint): Rate {
  const s = scaled.toString().padStart(RATE_DECIMALS + 1, "0");
  const int = s.slice(0, -RATE_DECIMALS);
  const frac = s.slice(-RATE_DECIMALS).replace(/0+$/, "");
  return frac ? `${int}.${frac}` : int;
}

function divRound(n: bigint, d: bigint): bigint {
  const q = n / d;
  const r = n % d;
  const twice = (r < 0n ? -r : r) * 2n;
  if (twice < d) return q;
  return n < 0n ? q - 1n : q + 1n; // half away from zero
}

/**
 * Minor units of `from` -> minor units of `to`, rounded to the nearest minor unit.
 * `scaledRate` is units of `to` per 1 unit of `from`, times 10^9. Exact, no floats.
 */
export function convertMinor(
  amount: bigint | MinorUnits,
  from: string,
  to: string,
  scaledRate: bigint,
): bigint {
  const value = BigInt(amount);
  if (from === to) return value;
  const num = value * scaledRate * 10n ** BigInt(currencyDigits(to));
  const den = RATE_SCALE * 10n ** BigInt(currencyDigits(from));
  return divRound(num, den);
}

export type Converter = {
  base: string;
  /** True for the main currency and for any currency with a rate. */
  can(currency: string): boolean;
  /** Null when there is no rate. */
  convert(amount: MinorUnits, currency: string): MinorUnits | null;
};

export function makeConverter(
  base: string,
  rates: ReadonlyArray<{ currency: string; rate: Rate }>,
): Converter {
  const scaled = new Map(rates.map((r) => [r.currency, rateToScaled(r.rate)]));
  return {
    base,
    can: (currency) => currency === base || scaled.has(currency),
    convert(amount, currency) {
      if (currency === base) return amount;
      const rate = scaled.get(currency);
      return rate === undefined ? null : convertMinor(amount, currency, base, rate).toString();
    },
  };
}

/** Adds amounts in different currencies in the main currency. `missing` lists those without a rate. */
export function totalInBase(
  items: ReadonlyArray<{ currency: string; amount: MinorUnits }>,
  converter: Converter,
): { total: MinorUnits; missing: string[] } {
  let total = 0n;
  const missing = new Set<string>();
  for (const { currency, amount } of items) {
    const converted = converter.convert(amount, currency);
    if (converted === null) missing.add(currency);
    else total += BigInt(converted);
  }
  return { total: total.toString(), missing: [...missing].sort() };
}

/** One row per month in the main currency, or null if any currency has no rate. */
export function mergeMonthly(
  rows: MonthlyReport["months"],
  converter: Converter,
): MonthlyReport["months"] | null {
  if (rows.some((r) => !converter.can(r.currency))) return null;
  const byMonth = new Map<string, { income: bigint; expense: bigint }>();
  for (const r of rows) {
    const cur = byMonth.get(r.month) ?? { income: 0n, expense: 0n };
    cur.income += BigInt(converter.convert(r.income, r.currency)!);
    cur.expense += BigInt(converter.convert(r.expense, r.currency)!);
    byMonth.set(r.month, cur);
  }
  return [...byMonth]
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([month, v]) => ({
      month,
      currency: converter.base,
      income: v.income.toString(),
      expense: v.expense.toString(),
      net: (v.income - v.expense).toString(),
    }));
}

/** Category totals in the main currency, largest first, or null if any currency has no rate. */
export function mergeCategories(
  items: CategoryReport["items"],
  converter: Converter,
): CategoryReport["items"] | null {
  if (items.some((i) => !converter.can(i.currency))) return null;
  const byCategory = new Map<string | null, bigint>();
  for (const i of items) {
    byCategory.set(
      i.categoryId,
      (byCategory.get(i.categoryId) ?? 0n) + BigInt(converter.convert(i.total, i.currency)!),
    );
  }
  return [...byCategory]
    .sort(([, a], [, b]) => (a === b ? 0 : a < b ? 1 : -1))
    .map(([categoryId, total]) => ({
      categoryId,
      currency: converter.base,
      total: total.toString(),
    }));
}
