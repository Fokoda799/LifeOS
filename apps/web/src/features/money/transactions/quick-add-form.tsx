"use client";

import {
  TRANSACTION_TYPES,
  parseAmount,
  type Account,
  type Category,
  type TransactionType,
} from "@lifeos/shared";
import { useTranslations } from "next-intl";
import { useRef, useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { AccountSelect } from "@/features/money/accounts/account-select";
import { CategoryBadge } from "@/features/money/categories/category-badge";
import { useCategoryName } from "@/features/money/categories/use-categories";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { readLastAccount, writeLastAccount } from "./last-account";
import {
  buildCreateInput,
  categoriesForType,
  localDay,
  transferTargets,
} from "./transaction-helpers";
import { useCreateTransaction } from "./use-transactions";

type When = "today" | "yesterday" | "other";
type Problem = "amount" | "category" | "to" | "date";

const chip = "rounded-xl border-2 px-3 py-2 text-sm font-extrabold transition-colors";
const chipOn = "border-primary bg-primary/10 text-primary";
const chipOff = "border-border text-muted-foreground hover:bg-muted";

/** A short add-transaction form: amount first, one tap for category, today by default. */
export function QuickAddForm({
  accounts,
  categories,
  onDone,
}: {
  accounts: Account[];
  categories: Category[];
  onDone: () => void;
}) {
  const t = useTranslations("Money.transactions");
  const tq = useTranslations("Money.quickAdd");
  const tv = useTranslations("Validation");
  const nameOf = useCategoryName();
  const create = useCreateTransaction();
  const amountRef = useRef<HTMLInputElement>(null);

  const active = accounts.filter((a) => a.archivedAt === null);

  const [type, setType] = useState<TransactionType>("expense");
  const [amount, setAmount] = useState("");
  const [accountId, setAccountId] = useState(
    () => active.find((a) => a.id === readLastAccount())?.id ?? active[0]?.id ?? "",
  );
  const [toAccountId, setToAccountId] = useState("");
  const [categoryId, setCategoryId] = useState("");
  const [when, setWhen] = useState<When>("today");
  const [otherDate, setOtherDate] = useState(() => localDay());
  const [note, setNote] = useState("");
  const [addAnother, setAddAnother] = useState(false);
  const [problem, setProblem] = useState<Problem | null>(null);

  const account = active.find((a) => a.id === accountId);
  const isTransfer = type === "transfer";
  const toOptions = transferTargets(active, account);
  const categoryOptions = categoriesForType(categories, type);
  // A choice that no longer fits (other type, other currency) counts as empty.
  const toId = toOptions.some((a) => a.id === toAccountId) ? toAccountId : "";
  const catId = categoryOptions.some((c) => c.id === categoryId) ? categoryId : "";

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const minor = parseAmount(amount.trim(), account?.currency ?? "MAD");
    if (!account || minor === null || minor === "0") {
      setProblem("amount");
      amountRef.current?.focus();
      return;
    }
    if (isTransfer ? !toId : !catId) {
      setProblem(isTransfer ? "to" : "category");
      return;
    }
    const date = when === "today" ? localDay() : when === "yesterday" ? localDay(-1) : otherDate;
    if (!/^\d{4}-\d{2}-\d{2}$/.test(date)) {
      setProblem("date");
      return;
    }
    setProblem(null);

    create.mutate(
      buildCreateInput(
        {
          type,
          accountId: account.id,
          toAccountId: toId,
          categoryId: catId,
          date,
          note: note.trim(),
        },
        minor,
      ),
      {
        onSuccess: () => {
          writeLastAccount(account.id);
          toast.success(t("toastCreated"));
          if (addAnother) {
            setAmount("");
            setNote("");
            amountRef.current?.focus();
          } else {
            onDone();
          }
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
      <div role="group" aria-label={t("type")} className="grid grid-cols-3 gap-2">
        {TRANSACTION_TYPES.map((value) => (
          <button
            key={value}
            type="button"
            aria-pressed={type === value}
            onClick={() => {
              setType(value);
              setProblem(null);
            }}
            className={cn(chip, "text-center", type === value ? chipOn : chipOff)}
          >
            {t(`types.${value}`)}
          </button>
        ))}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="quick-amount">
          {t("amount")}
          {account && <bdi dir="ltr"> ({account.currency})</bdi>}
        </Label>
        <Input
          ref={amountRef}
          id="quick-amount"
          dir="ltr"
          inputMode="decimal"
          autoComplete="off"
          autoFocus
          placeholder="0.00"
          value={amount}
          onChange={(e) => setAmount(e.target.value)}
          aria-invalid={problem === "amount"}
          aria-describedby={problem === "amount" ? "quick-amount-error" : undefined}
          className="h-14 text-2xl font-extrabold"
        />
        {problem === "amount" && (
          <p id="quick-amount-error" role="alert" className="text-sm text-destructive">
            {tv("amount")}
          </p>
        )}
      </div>

      {!isTransfer && (
        <fieldset className="grid gap-2">
          <legend className="mb-2 text-sm font-bold">{t("category")}</legend>
          <div className="grid max-h-70 grid-cols-3 gap-2 overflow-y-auto sm:grid-cols-4">
            {categoryOptions.map((c) => (
              <button
                key={c.id}
                type="button"
                aria-pressed={catId === c.id}
                onClick={() => {
                  setCategoryId(c.id);
                  setProblem(null);
                }}
                className={cn(
                  "grid justify-items-center gap-1 rounded-xl border-2 p-2 text-xs font-bold transition-colors",
                  catId === c.id ? "border-primary bg-primary/10" : "border-border hover:bg-muted",
                )}
              >
                <CategoryBadge icon={c.icon} color={c.color} className="size-9 rounded-xl" />
                <span dir="auto" className="w-full truncate text-center">
                  {nameOf(c)}
                </span>
              </button>
            ))}
          </div>
          {problem === "category" && (
            <p role="alert" className="text-sm text-destructive">
              {tv("required")}
            </p>
          )}
        </fieldset>
      )}

      <div className="grid gap-2">
        <Label htmlFor="quick-account">{isTransfer ? t("fromAccount") : t("account")}</Label>
        <AccountSelect
          id="quick-account"
          accounts={active}
          value={accountId}
          onValueChange={setAccountId}
        />
      </div>

      {isTransfer && (
        <div className="grid gap-2">
          <Label htmlFor="quick-to">{t("toAccount")}</Label>
          <AccountSelect
            id="quick-to"
            accounts={toOptions}
            value={toId}
            placeholder={t("chooseAccount")}
            invalid={problem === "to"}
            onValueChange={(id) => {
              setToAccountId(id);
              setProblem(null);
            }}
          />
          {toOptions.length === 0 && account && (
            <p className="text-sm text-muted-foreground">
              {t("noMatchingAccount", { currency: account.currency })}
            </p>
          )}
          {problem === "to" && (
            <p role="alert" className="text-sm text-destructive">
              {tv("required")}
            </p>
          )}
        </div>
      )}

      <div className="grid gap-2">
        <p className="text-sm font-bold">{t("date")}</p>
        <div role="group" aria-label={t("date")} className="flex flex-wrap gap-2">
          {(["today", "yesterday", "other"] as const).map((value) => (
            <button
              key={value}
              type="button"
              aria-pressed={when === value}
              onClick={() => setWhen(value)}
              className={cn(chip, when === value ? chipOn : chipOff)}
            >
              {tq(value === "other" ? "otherDate" : value)}
            </button>
          ))}
        </div>
        {when === "other" && (
          <Input
            type="date"
            dir="ltr"
            aria-label={t("date")}
            value={otherDate}
            onChange={(e) => setOtherDate(e.target.value)}
            aria-invalid={problem === "date"}
          />
        )}
        {problem === "date" && (
          <p role="alert" className="text-sm text-destructive">
            {tv("required")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="quick-note">{t("note")}</Label>
        <Input
          id="quick-note"
          dir="auto"
          autoComplete="off"
          maxLength={200}
          placeholder={t("notePlaceholder")}
          value={note}
          onChange={(e) => setNote(e.target.value)}
        />
      </div>

      <div className="flex flex-wrap items-center justify-between gap-3">
        <label className="flex cursor-pointer items-center gap-2 text-sm font-bold">
          <input
            type="checkbox"
            checked={addAnother}
            onChange={(e) => setAddAnother(e.target.checked)}
            className="size-4 accent-primary"
          />
          {tq("addAnother")}
        </label>
        <Button type="submit" size="lg" disabled={create.isPending}>
          {create.isPending ? tq("adding") : tq("add")}
        </Button>
      </div>
    </form>
  );
}
