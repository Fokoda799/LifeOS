"use client";

import { formatMinor } from "@lifeos/shared";
import { useLocale } from "next-intl";
import { cn } from "@/lib/utils";

/** Amounts are always left-to-right and tabular, also inside Arabic text. */
export function Amount({
  minor,
  currency,
  className,
}: {
  minor: string;
  currency: string;
  className?: string;
}) {
  const locale = useLocale();
  return (
    <bdi dir="ltr" className={cn("tabular-nums", className)}>
      {formatMinor(minor, currency, locale)}
    </bdi>
  );
}

/**
 * Formats an amount as plain text for use inside a translated sentence. The number is wrapped
 * in left-to-right isolates so it reads correctly inside Arabic text too.
 */
export function useFormatAmount() {
  const locale = useLocale();
  return (minor: string, currency: string) => `⁦${formatMinor(minor, currency, locale)}⁩`;
}
