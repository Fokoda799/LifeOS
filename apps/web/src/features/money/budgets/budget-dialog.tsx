"use client";

import { minorToInput, parseAmount, type Budget, type Category } from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { OptionSelect } from "@/components/ui/select";
import { CategorySelect } from "@/features/money/categories/category-select";
import { monthLabel } from "@/features/money/transactions/period";
import { ApiRequestError } from "@/lib/api";
import { CURRENCIES } from "@/lib/currencies";
import { useSetBudget } from "./use-budgets";

export function BudgetDialog({
  open,
  budget,
  month,
  categories,
  defaultCurrency,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  budget?: Budget;
  /** "YYYY-MM": the month being viewed, which the limit applies from. */
  month: string;
  /** Active expense categories. */
  categories: Category[];
  defaultCurrency: string;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.budgets");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      {/* Dialogs render in a portal, so data-tool has to be repeated here. */}
      <DialogContent data-tool="money" className="max-h-[90dvh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {budget ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        <BudgetForm
          budget={budget}
          month={month}
          categories={categories}
          defaultCurrency={defaultCurrency}
          onDone={() => onOpenChange(false)}
        />
      </DialogContent>
    </Dialog>
  );
}

function BudgetForm({
  budget,
  month,
  categories,
  defaultCurrency,
  onDone,
}: {
  budget?: Budget;
  month: string;
  categories: Category[];
  defaultCurrency: string;
  onDone: () => void;
}) {
  const t = useTranslations("Money.budgets");
  const tv = useTranslations("Validation");
  const locale = useLocale();
  const set = useSetBudget();

  // "" = the overall limit
  const [scope, setScope] = useState(budget?.categoryId ?? "");
  const [currency, setCurrency] = useState(budget?.currency ?? defaultCurrency);
  const [amount, setAmount] = useState(budget ? minorToInput(budget.amount, budget.currency) : "");
  const [invalid, setInvalid] = useState(false);

  const currencyNames = new Intl.DisplayNames(locale, { type: "currency" });

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const minor = parseAmount(amount.trim(), currency);
    if (minor === null || minor === "0") {
      setInvalid(true);
      return;
    }
    setInvalid(false);
    set.mutate(
      { categoryId: scope || null, currency, amount: minor, from: month },
      {
        onSuccess: () => {
          toast.success(t("toastSaved"));
          onDone();
        },
        onError: (error) =>
          toast.error(
            error instanceof ApiRequestError && error.status === 409
              ? t("errorArchived")
              : t("errorSave"),
          ),
      },
    );
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="budget-scope">{t("scope")}</Label>
        <CategorySelect
          id="budget-scope"
          categories={categories}
          allLabel={t("overall")}
          value={scope}
          onValueChange={setScope}
          disabled={!!budget}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="budget-currency">{t("currency")}</Label>
        <OptionSelect
          id="budget-currency"
          value={currency}
          onValueChange={setCurrency}
          disabled={!!budget}
          options={CURRENCIES.map((c) => ({
            value: c,
            label: c,
            description: currencyNames.of(c),
          }))}
        />
        {budget && <p className="text-sm text-muted-foreground">{t("locked")}</p>}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="budget-amount">
          {t("amount")}
          <bdi dir="ltr"> ({currency})</bdi>
        </Label>
        <Input
          id="budget-amount"
          dir="ltr"
          inputMode="decimal"
          autoComplete="off"
          autoFocus
          placeholder="0.00"
          value={amount}
          onChange={(e) => setAmount(e.target.value)}
          aria-invalid={invalid}
          aria-describedby={invalid ? "budget-amount-error" : "budget-from"}
        />
        {invalid && (
          <p id="budget-amount-error" role="alert" className="text-sm text-destructive">
            {tv("amount")}
          </p>
        )}
        <p id="budget-from" className="text-sm text-muted-foreground">
          {t("fromMonth", { month: monthLabel(month, locale) })}
        </p>
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={set.isPending}>
          {budget
            ? set.isPending
              ? t("saving")
              : t("save")
            : set.isPending
              ? t("creating")
              : t("create")}
        </Button>
      </DialogFooter>
    </form>
  );
}
