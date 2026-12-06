"use client";

import type { Converter } from "@lifeos/shared";
import { useTranslations } from "next-intl";
import { Link } from "@/i18n/navigation";

/**
 * Shown under a total that spans currencies: says whether it was combined in the main currency
 * or which currencies still need a rate. Renders nothing when there is one currency.
 */
export function RatesNote({
  currencies,
  converter,
}: {
  currencies: readonly string[];
  converter: Converter | null;
}) {
  const t = useTranslations("Money.rates");
  const distinct = [...new Set(currencies)];
  if (!converter || distinct.length <= 1) return null;
  const missing = distinct.filter((c) => !converter.can(c));
  return (
    <p className="text-sm text-muted-foreground">
      {missing.length === 0
        ? t("combinedNote", { currency: converter.base })
        : t("missingNote", { currencies: missing.join(", ") })}{" "}
      <Link
        href="/money/rates"
        className="font-bold text-primary underline-offset-4 hover:underline"
      >
        {t("editRates")}
      </Link>
    </p>
  );
}
