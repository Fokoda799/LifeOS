"use client";

import type { Category, CategoryColor, SpendingBreakdown } from "@lifeos/shared";
import { useTranslations } from "next-intl";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { categoryStrokeClasses } from "@/features/money/categories/category-style";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { Amount, useFormatAmount } from "@/features/money/shared/amount";
import { cn } from "@/lib/utils";

const MAX_SLICES = 5;
const SIZE = 168;
const STROKE = 22;

type Slice = {
  key: string;
  name: string;
  total: bigint;
  color: CategoryColor | null;
  category: Category | null;
};

/** Where the money went this month, for one currency. The five biggest categories, then "Other". */
export function SpendingDonut({
  items,
  currency,
  categoryById,
  kind = "expense",
}: {
  items: SpendingBreakdown["items"];
  currency: string;
  categoryById: Map<string, Category>;
  /** Changes the wording in the middle of the ring and for screen readers. */
  kind?: "expense" | "income";
}) {
  const t = useTranslations("Money.dashboard");
  const tt = useTranslations("Money.transactions");
  const nameOf = useCategoryName();
  const format = useFormatAmount();

  const all: Slice[] = items.map((item) => {
    const category = item.categoryId ? (categoryById.get(item.categoryId) ?? null) : null;
    return {
      key: item.categoryId ?? "none",
      name: category ? nameOf(category) : tt("uncategorized"),
      total: BigInt(item.total),
      color: category?.color ?? "slate",
      category,
    };
  });
  const shown = all.slice(0, MAX_SLICES);
  const rest = all.slice(MAX_SLICES);
  const slices: Slice[] =
    rest.length > 0
      ? [
          ...shown,
          {
            key: "other",
            name: t("other"),
            total: rest.reduce((sum, s) => sum + s.total, BigInt(0)),
            color: null,
            category: null,
          },
        ]
      : shown;

  const total = slices.reduce((sum, s) => sum + s.total, BigInt(0));
  if (total <= BigInt(0)) return null;

  const radius = (SIZE - STROKE) / 2;
  const circumference = 2 * Math.PI * radius;
  const shares = slices.map((slice) => Number((slice.total * BigInt(10000)) / total) / 10000);
  const arcs = slices.map((slice, i) => {
    const before = shares.slice(0, i).reduce((sum, v) => sum + v, 0);
    return {
      slice,
      share: shares[i],
      length: shares[i] * circumference,
      offset: before * circumference,
    };
  });

  return (
    <div className="grid items-center gap-6 sm:grid-cols-[auto_1fr]">
      <div
        role="img"
        aria-label={t(kind === "income" ? "donutLabelIncome" : "donutLabel", {
          total: format(total.toString(), currency),
        })}
        className="relative mx-auto grid place-items-center"
        style={{ width: SIZE, height: SIZE }}
      >
        <svg
          width={SIZE}
          height={SIZE}
          viewBox={`0 0 ${SIZE} ${SIZE}`}
          className="-rotate-90"
          aria-hidden
        >
          <circle
            cx={SIZE / 2}
            cy={SIZE / 2}
            r={radius}
            fill="none"
            strokeWidth={STROKE}
            className="stroke-border"
          />
          {arcs.map(({ slice, length, offset: start }) => (
            <circle
              key={slice.key}
              cx={SIZE / 2}
              cy={SIZE / 2}
              r={radius}
              fill="none"
              strokeWidth={STROKE}
              strokeDasharray={`${Math.max(length - 2, 0)} ${circumference}`}
              strokeDashoffset={-start}
              className={
                slice.color ? categoryStrokeClasses[slice.color] : "stroke-muted-foreground"
              }
            />
          ))}
        </svg>
        <div aria-hidden className="absolute grid max-w-[7rem] place-items-center text-center">
          <span className="text-xs font-bold text-muted-foreground">
            {t(kind === "income" ? "earned" : "spent")}
          </span>
          <Amount
            minor={total.toString()}
            currency={currency}
            className="text-base font-extrabold"
          />
        </div>
      </div>

      <ul className="grid gap-2">
        {arcs.map(({ slice, share }) => (
          <li key={slice.key} className="flex items-center gap-3">
            {slice.category ? (
              <CategoryBadge
                icon={slice.category.icon}
                color={slice.category.color}
                className="size-8 rounded-lg"
              />
            ) : (
              <span
                aria-hidden
                className={cn(
                  "size-8 shrink-0 rounded-lg",
                  slice.key === "other" ? "bg-muted-foreground/30" : "bg-cat-slate/15",
                )}
              />
            )}
            <span dir="auto" className="min-w-0 flex-1 truncate font-bold">
              {slice.name}
            </span>
            <span className="text-sm text-muted-foreground tabular-nums">
              {t("percent", { value: Math.round(share * 100) })}
            </span>
            <Amount
              minor={slice.total.toString()}
              currency={currency}
              className="text-sm font-extrabold"
            />
          </li>
        ))}
      </ul>
    </div>
  );
}
