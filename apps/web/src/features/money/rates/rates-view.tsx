"use client";

import { convertMinor, formatMinor, parseRate, rateToScaled } from "@lifeos/shared";
import { Trash2 } from "lucide-react";
import { useLocale, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { ApiRequestError } from "@/lib/api";
import { useRates, useRemoveRate, useSetRate } from "./use-rates";

function RateRow({
  base,
  currency,
  rate,
}: {
  base: string;
  currency: string;
  rate: string | null;
}) {
  const t = useTranslations("Money.rates");
  const locale = useLocale();
  const set = useSetRate();
  const remove = useRemoveRate();
  const [text, setText] = useState(rate ?? "");
  const [touched, setTouched] = useState(false);

  const parsed = parseRate(text);
  const invalid = touched && text.trim() !== "" && parsed === null;
  const changed = parsed !== null && parsed !== rate;
  const id = `rate-${currency}`;

  function save() {
    setTouched(true);
    if (!parsed) return;
    set.mutate(
      { currency, rate: parsed },
      {
        onSuccess: () => {
          setText(parsed);
          toast.success(t("saved", { currency }));
        },
        onError: (error) => {
          toast.error(
            error instanceof ApiRequestError && typeof error.body.message === "string"
              ? error.body.message
              : t("errorSave"),
          );
        },
      },
    );
  }

  // Shows what 100 of the currency is worth, so a typo in the rate is easy to spot.
  const example = parsed
    ? formatMinor(
        convertMinor("10000", currency, base, rateToScaled(parsed)).toString(),
        base,
        locale,
      )
    : null;

  return (
    <li className="grid gap-3 rounded-2xl border-2 border-border p-4">
      <Label htmlFor={id} className="text-base font-extrabold">
        <bdi dir="ltr">{currency}</bdi>
      </Label>
      <div className="flex flex-wrap items-center gap-2">
        <span className="tabular-nums" dir="ltr">
          1 {currency} =
        </span>
        <Input
          id={id}
          inputMode="decimal"
          dir="ltr"
          className="w-36"
          value={text}
          aria-invalid={invalid}
          aria-describedby={invalid ? `${id}-error` : undefined}
          onChange={(e) => setText(e.target.value)}
          onBlur={() => setTouched(true)}
          onKeyDown={(e) => e.key === "Enter" && save()}
        />
        <span dir="ltr">{base}</span>
        <Button onClick={save} disabled={!changed || set.isPending}>
          {t("save")}
        </Button>
        {rate !== null && (
          <Button
            variant="ghost"
            size="icon"
            aria-label={t("remove", { currency })}
            disabled={remove.isPending}
            onClick={() =>
              remove.mutate(currency, {
                onSuccess: () => {
                  setText("");
                  setTouched(false);
                  toast.success(t("removed", { currency }));
                },
                onError: () => toast.error(t("errorSave")),
              })
            }
          >
            <Trash2 aria-hidden />
          </Button>
        )}
      </div>
      {invalid && (
        <p id={`${id}-error`} role="alert" className="text-sm text-expense">
          {t("invalid")}
        </p>
      )}
      {example && (
        <p className="text-sm text-muted-foreground">
          {t("example", { from: formatMinor("10000", currency, locale), to: example })}
        </p>
      )}
    </li>
  );
}

export function RatesView() {
  const t = useTranslations("Money.rates");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useRates();

  if (isPending) return <p className="text-muted-foreground">{tc("loading")}</p>;
  if (isError) {
    return (
      <div className="flex flex-wrap items-center gap-3">
        <p role="alert" className="text-destructive">
          {t("errorLoad")}
        </p>
        <Button variant="outline" size="sm" onClick={() => refetch()}>
          {tc("retry")}
        </Button>
      </div>
    );
  }

  const byCurrency = new Map(data.rates.map((r) => [r.currency, r.rate]));
  const currencies = [...new Set([...data.used, ...data.rates.map((r) => r.currency)])].sort();

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("description", { currency: data.base })}</p>

      <section className="grid gap-4 rounded-3xl border-2 border-border bg-card p-5">
        <div>
          <h2 className="text-xl">{t("title")}</h2>
          <p className="text-sm text-muted-foreground">{t("hint", { currency: data.base })}</p>
        </div>
        {currencies.length === 0 ? (
          <p className="text-muted-foreground">{t("empty", { currency: data.base })}</p>
        ) : (
          <ul className="grid gap-3">
            {currencies.map((currency) => (
              <RateRow
                key={`${currency}:${byCurrency.get(currency) ?? ""}`}
                base={data.base}
                currency={currency}
                rate={byCurrency.get(currency) ?? null}
              />
            ))}
          </ul>
        )}
        <p className="text-sm text-muted-foreground">{t("budgetsNote", { currency: data.base })}</p>
      </section>
    </div>
  );
}
