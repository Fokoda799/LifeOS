"use client";

import { parseAmount, type ContributionKind, type Goal } from "@lifeos/shared";
import { useTranslations } from "next-intl";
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
import { useFormatAmount } from "@/features/money/shared/amount";
import { localDay } from "@/features/money/transactions/transaction-helpers";
import { ApiRequestError } from "@/lib/api";
import { useAddContribution } from "./use-goals";

/** Adds money to a goal, or takes some out. A goal is a pot you track, not a bank account. */
export function ContributionDialog({
  goal,
  kind,
  onOpenChange,
}: {
  goal: Goal | null;
  kind: ContributionKind;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.goals");
  return (
    <Dialog open={!!goal} onOpenChange={onOpenChange}>
      {goal && (
        <DialogContent data-tool="money" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold">
              {t(kind === "deposit" ? "depositTitle" : "withdrawTitle", { name: goal.name })}
            </DialogTitle>
            <DialogDescription>
              {t(kind === "deposit" ? "depositDescription" : "withdrawDescription")}
            </DialogDescription>
          </DialogHeader>
          <ContributionForm goal={goal} kind={kind} onDone={() => onOpenChange(false)} />
        </DialogContent>
      )}
    </Dialog>
  );
}

function ContributionForm({
  goal,
  kind,
  onDone,
}: {
  goal: Goal;
  kind: ContributionKind;
  onDone: () => void;
}) {
  const t = useTranslations("Money.goals");
  const tv = useTranslations("Validation");
  const format = useFormatAmount();
  const add = useAddContribution();

  const [amount, setAmount] = useState("");
  const [date, setDate] = useState(localDay());
  const [note, setNote] = useState("");
  const [error, setError] = useState<"amount" | "tooMuch" | "date" | null>(null);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const minor = parseAmount(amount.trim(), goal.currency);
    if (minor === null || minor === "0") return setError("amount");
    if (kind === "withdrawal" && BigInt(minor) > BigInt(goal.saved)) return setError("tooMuch");
    if (!date) return setError("date");
    setError(null);

    add.mutate(
      {
        goalId: goal.id,
        input: { kind, amount: minor, date, note: note.trim() || undefined },
      },
      {
        onSuccess: () => {
          toast.success(t(kind === "deposit" ? "toastDeposited" : "toastWithdrawn"));
          onDone();
        },
        onError: (e) =>
          toast.error(
            e instanceof ApiRequestError && e.status === 409 ? t("errorTooMuch") : t("errorSave"),
          ),
      },
    );
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="contribution-amount">
          {t("amount")}
          <bdi dir="ltr"> ({goal.currency})</bdi>
        </Label>
        <Input
          id="contribution-amount"
          dir="ltr"
          inputMode="decimal"
          autoComplete="off"
          autoFocus
          placeholder="0.00"
          value={amount}
          onChange={(e) => setAmount(e.target.value)}
          aria-invalid={error === "amount" || error === "tooMuch"}
        />
        {kind === "withdrawal" && (
          <p className="text-sm text-muted-foreground">
            {t("availableToWithdraw", { amount: format(goal.saved, goal.currency) })}
          </p>
        )}
        {(error === "amount" || error === "tooMuch") && (
          <p role="alert" className="text-sm text-destructive">
            {error === "amount" ? tv("amount") : t("errorTooMuch")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="contribution-date">{t("date")}</Label>
        <Input
          id="contribution-date"
          type="date"
          dir="ltr"
          value={date}
          onChange={(e) => setDate(e.target.value)}
          aria-invalid={error === "date"}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="contribution-note">{t("note")}</Label>
        <Input
          id="contribution-note"
          dir="auto"
          autoComplete="off"
          maxLength={200}
          value={note}
          onChange={(e) => setNote(e.target.value)}
        />
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={add.isPending}>
          {kind === "deposit" ? t("deposit") : t("withdraw")}
        </Button>
      </DialogFooter>
    </form>
  );
}
