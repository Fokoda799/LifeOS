"use client";

import {
  MAX_RECURRENCE_INTERVAL,
  RECURRENCE_FREQUENCIES,
  TRANSACTION_TYPES,
  minorToInput,
  parseAmount,
  type Account,
  type Category,
  type CreateRecurringInput,
  type Recurring,
  type RecurrenceFrequency,
  type TransactionType,
} from "@lifeos/shared";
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
import { AccountSelect } from "@/features/money/accounts/account-select";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { dayLabel } from "@/features/money/transactions/period";
import { localDay } from "@/features/money/transactions/transaction-helpers";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { useCreateRecurring, useUpdateRecurring } from "./use-recurring";

export function RecurringDialog({
  open,
  rule,
  accounts,
  categories,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  rule?: Recurring;
  accounts: Account[];
  categories: Category[];
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.recurring");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      {/* Dialogs render in a portal, so data-tool has to be repeated here. */}
      <DialogContent data-tool="money" className="max-h-[90dvh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {rule ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        <RecurringForm
          rule={rule}
          accounts={accounts}
          categories={categories}
          onDone={() => onOpenChange(false)}
        />
      </DialogContent>
    </Dialog>
  );
}

function RecurringForm({
  rule,
  accounts,
  categories,
  onDone,
}: {
  rule?: Recurring;
  accounts: Account[];
  categories: Category[];
  onDone: () => void;
}) {
  const t = useTranslations("Money.recurring");
  const tt = useTranslations("Money.transactions");
  const tv = useTranslations("Validation");
  const locale = useLocale();
  const nameOf = useCategoryName();
  const create = useCreateRecurring();
  const update = useUpdateRecurring();
  const pending = create.isPending || update.isPending;

  // An existing rule keeps an account or category that was archived since.
  const usableAccounts = accounts.filter(
    (a) => a.archivedAt === null || a.id === rule?.accountId || a.id === rule?.toAccountId,
  );

  const [type, setType] = useState<TransactionType>(rule?.type ?? "expense");
  const [amount, setAmount] = useState(rule ? minorToInput(rule.amount, rule.currency) : "");
  const [accountId, setAccountId] = useState(rule?.accountId ?? usableAccounts[0]?.id ?? "");
  const [toAccountId, setToAccountId] = useState(rule?.toAccountId ?? "");
  const [categoryId, setCategoryId] = useState(rule?.categoryId ?? "");
  const [frequency, setFrequency] = useState<RecurrenceFrequency>(rule?.frequency ?? "monthly");
  const [interval, setInterval] = useState(String(rule?.interval ?? 1));
  const [startsOn, setStartsOn] = useState(rule?.startsOn ?? localDay());
  const [endsOn, setEndsOn] = useState(rule?.endsOn ?? "");
  const [note, setNote] = useState(rule?.note ?? "");
  const [errors, setErrors] = useState<Record<string, string>>({});

  const account = accounts.find((a) => a.id === accountId);
  const isTransfer = type === "transfer";
  const toOptions = usableAccounts.filter(
    (a) => a.id !== accountId && a.currency === account?.currency,
  );
  const categoryOptions = categories.filter(
    (c) => c.kind === type && (c.archivedAt === null || c.id === rule?.categoryId),
  );

  function chooseAccount(id: string) {
    setAccountId(id);
    // A transfer destination has to share the new source's currency.
    const next = accounts.find((a) => a.id === id);
    const target = accounts.find((a) => a.id === toAccountId);
    if (target && (target.id === id || target.currency !== next?.currency)) setToAccountId("");
  }

  function chooseType(next: TransactionType) {
    setType(next);
    setCategoryId("");
    setToAccountId("");
  }

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const found: Record<string, string> = {};

    const minor = parseAmount(amount.trim(), account?.currency ?? "MAD");
    if (minor === null || minor === "0") found.amount = "amount";
    if (!accountId) found.accountId = "required";
    if (isTransfer && !toAccountId) found.toAccountId = "required";
    if (!isTransfer && !categoryId) found.categoryId = "required";

    const count = Number(interval);
    if (!rule && (!Number.isInteger(count) || count < 1 || count > MAX_RECURRENCE_INTERVAL)) {
      found.interval = "interval";
    }
    if (!rule && !startsOn) found.startsOn = "required";
    if (endsOn && startsOn && endsOn < startsOn) found.endsOn = "endBeforeStart";

    setErrors(found);
    if (Object.keys(found).length > 0 || minor === null) return;

    const callbacks = {
      onSuccess: () => {
        toast.success(t(rule ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorArchived")
            : t("errorSave"),
        ),
    };

    if (rule) {
      update.mutate(
        {
          id: rule.id,
          input: {
            amount: minor,
            accountId,
            note: note.trim() || null,
            endsOn: endsOn || null,
            ...(isTransfer ? { toAccountId } : { categoryId }),
          },
        },
        callbacks,
      );
      return;
    }

    const schedule = {
      amount: minor,
      accountId,
      frequency,
      interval: count,
      startsOn,
      endsOn: endsOn || undefined,
      note: note.trim() || undefined,
    };
    const input: CreateRecurringInput =
      type === "transfer" ? { type, toAccountId, ...schedule } : { type, categoryId, ...schedule };
    create.mutate(input, callbacks);
  }

  const error = (key: string) =>
    errors[key] ? (
      <p role="alert" className="text-sm text-destructive">
        {errors[key] === "endBeforeStart"
          ? t("errorEndBeforeStart")
          : errors[key] === "interval"
            ? t("errorInterval", { max: MAX_RECURRENCE_INTERVAL })
            : tv(errors[key] as "amount" | "required")}
      </p>
    ) : null;

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      {rule ? (
        <p className="text-sm text-muted-foreground">
          <span className="font-bold text-foreground">{tt(`types.${rule.type}`)}</span>
          {" · "}
          {t(`every.${rule.frequency}`, { interval: rule.interval })}
          {" · "}
          {t("startedOn", { date: dayLabel(rule.startsOn, locale) })}
          <br />
          {t("scheduleLocked")}
        </p>
      ) : (
        <fieldset className="grid gap-2">
          <legend className="mb-2 text-sm font-bold">{tt("type")}</legend>
          <div className="grid grid-cols-3 gap-2">
            {TRANSACTION_TYPES.map((value) => (
              <button
                key={value}
                type="button"
                aria-pressed={type === value}
                onClick={() => chooseType(value)}
                className={cn(
                  "flex items-center justify-center rounded-xl border-2 border-border p-3 text-sm font-bold transition-colors",
                  type === value && "border-primary bg-primary/10 text-primary",
                )}
              >
                {tt(`types.${value}`)}
              </button>
            ))}
          </div>
        </fieldset>
      )}

      <div className="grid gap-2">
        <Label htmlFor="rec-amount">
          {tt("amount")}
          {account && <bdi dir="ltr"> ({account.currency})</bdi>}
        </Label>
        <Input
          id="rec-amount"
          dir="ltr"
          inputMode="decimal"
          autoComplete="off"
          autoFocus
          placeholder="0.00"
          value={amount}
          onChange={(e) => setAmount(e.target.value)}
          aria-invalid={!!errors.amount}
        />
        {error("amount")}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="rec-account">{isTransfer ? tt("fromAccount") : tt("account")}</Label>
        <AccountSelect
          id="rec-account"
          accounts={usableAccounts}
          value={accountId}
          onValueChange={chooseAccount}
        />
      </div>

      {isTransfer ? (
        <div className="grid gap-2">
          <Label htmlFor="rec-to">{tt("toAccount")}</Label>
          <AccountSelect
            id="rec-to"
            accounts={toOptions}
            value={toAccountId}
            placeholder={tt("chooseAccount")}
            invalid={!!errors.toAccountId}
            onValueChange={setToAccountId}
          />
          {toOptions.length === 0 && account && (
            <p className="text-sm text-muted-foreground">
              {tt("noMatchingAccount", { currency: account.currency })}
            </p>
          )}
          {error("toAccountId")}
        </div>
      ) : (
        <fieldset className="grid gap-2">
          <legend className="mb-2 text-sm font-bold">{tt("category")}</legend>
          <div className="grid grid-cols-2 gap-2 sm:grid-cols-3">
            {categoryOptions.map((c) => (
              <button
                key={c.id}
                type="button"
                aria-pressed={categoryId === c.id}
                onClick={() => setCategoryId(c.id)}
                className={cn(
                  "flex items-center gap-2 rounded-xl border-2 border-border p-2 text-start text-sm font-bold transition-colors",
                  categoryId === c.id && "border-primary bg-primary/10",
                )}
              >
                <CategoryBadge icon={c.icon} color={c.color} className="size-8 rounded-xl" />
                <span dir="auto" className="min-w-0 truncate">
                  {nameOf(c)}
                </span>
              </button>
            ))}
          </div>
          {error("categoryId")}
        </fieldset>
      )}

      {!rule && (
        <div className="grid gap-2">
          <Label htmlFor="rec-interval">{t("repeats")}</Label>
          <div className="grid grid-cols-[6rem_1fr] gap-2">
            <Input
              id="rec-interval"
              dir="ltr"
              inputMode="numeric"
              autoComplete="off"
              aria-label={t("everyN")}
              value={interval}
              onChange={(e) => setInterval(e.target.value.replace(/\D/g, "").slice(0, 2))}
              aria-invalid={!!errors.interval}
            />
            <OptionSelect
              id="rec-frequency"
              value={frequency}
              onValueChange={(v) => setFrequency(v as RecurrenceFrequency)}
              options={RECURRENCE_FREQUENCIES.map((f) => ({ value: f, label: t(`units.${f}`) }))}
            />
          </div>
          {error("interval")}
        </div>
      )}

      {!rule && (
        <div className="grid gap-2">
          <Label htmlFor="rec-start">{t("startsOn")}</Label>
          <Input
            id="rec-start"
            type="date"
            dir="ltr"
            value={startsOn}
            onChange={(e) => setStartsOn(e.target.value)}
            aria-invalid={!!errors.startsOn}
          />
          {error("startsOn")}
        </div>
      )}

      <div className="grid gap-2">
        <Label htmlFor="rec-end">{t("endsOn")}</Label>
        <Input
          id="rec-end"
          type="date"
          dir="ltr"
          value={endsOn}
          onChange={(e) => setEndsOn(e.target.value)}
          aria-invalid={!!errors.endsOn}
        />
        <p className="text-sm text-muted-foreground">{t("endsOnHint")}</p>
        {error("endsOn")}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="rec-note">{tt("note")}</Label>
        <Input
          id="rec-note"
          dir="auto"
          autoComplete="off"
          maxLength={200}
          placeholder={tt("notePlaceholder")}
          value={note}
          onChange={(e) => setNote(e.target.value)}
        />
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={pending}>
          {rule ? (pending ? t("saving") : t("save")) : pending ? t("creating") : t("create")}
        </Button>
      </DialogFooter>
    </form>
  );
}
