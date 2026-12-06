"use client";

import { totalInBase, type ContributionKind, type Goal } from "@lifeos/shared";
import { Plus, Target } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { useMe } from "@/features/auth/use-auth";
import { RatesNote } from "@/features/money/rates/rates-note";
import { useConverter } from "@/features/money/rates/use-rates";
import { Amount } from "@/features/money/shared/amount";
import { ContributionDialog } from "./contribution-dialog";
import { DeleteGoalDialog } from "./delete-goal-dialog";
import { GoalCard } from "./goal-card";
import { GoalDialog } from "./goal-dialog";
import { HistoryDialog } from "./history-dialog";
import { useGoals, useUpdateGoal } from "./use-goals";

export function GoalsView() {
  const t = useTranslations("Money.goals");
  const tc = useTranslations("Common");
  const { data: user } = useMe();
  const { data, isPending, isError, refetch } = useGoals();
  const update = useUpdateGoal();

  // null = closed, {} = add, { goal } = edit
  const [dialog, setDialog] = useState<{ goal?: Goal } | null>(null);
  const [contribution, setContribution] = useState<{ goal: Goal; kind: ContributionKind } | null>(
    null,
  );
  const [history, setHistory] = useState<Goal | null>(null);
  const [deleting, setDeleting] = useState<Goal | null>(null);

  const converter = useConverter();
  const goals = data?.goals ?? [];
  const active = goals.filter((g) => g.archivedAt === null);
  const archived = goals.filter((g) => g.archivedAt !== null);

  const goalCurrencies = active.map((g) => g.currency);
  const combined =
    converter && new Set(goalCurrencies).size > 1 && goalCurrencies.every((c) => converter.can(c))
      ? {
          saved: totalInBase(
            active.map((g) => ({ currency: g.currency, amount: g.saved })),
            converter,
          ).total,
          target: totalInBase(
            active.map((g) => ({ currency: g.currency, amount: g.targetAmount })),
            converter,
          ).total,
        }
      : null;

  function toggleArchive(goal: Goal) {
    const archiving = goal.archivedAt === null;
    update.mutate(
      { id: goal.id, input: { archived: archiving } },
      {
        onSuccess: () => toast.success(t(archiving ? "toastArchived" : "toastRestored")),
        onError: () => toast.error(t("errorSave")),
      },
    );
  }

  const card = (goal: Goal) => (
    <GoalCard
      key={goal.id}
      goal={goal}
      onDeposit={() => setContribution({ goal, kind: "deposit" })}
      onWithdraw={() => setContribution({ goal, kind: "withdrawal" })}
      onHistory={() => setHistory(goal)}
      onEdit={() => setDialog({ goal })}
      onToggleArchive={() => toggleArchive(goal)}
      onDelete={() => setDeleting(goal)}
    />
  );

  return (
    <div className="mx-auto grid max-w-4xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button onClick={() => setDialog({})}>
          <Plus aria-hidden />
          {t("add")}
        </Button>
      </div>

      {isPending && <p className="text-muted-foreground">{tc("loading")}</p>}

      {isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {data && goals.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Target aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {active.length > 1 && converter && new Set(goalCurrencies).size > 1 && (
        <section className="grid gap-1 rounded-3xl border-2 border-border bg-card p-5">
          {combined && (
            <p className="text-lg font-extrabold">
              {t("combinedTotal", { currency: converter.base })}{" "}
              <Amount minor={combined.saved} currency={converter.base} />
              <span className="text-muted-foreground"> / </span>
              <Amount
                minor={combined.target}
                currency={converter.base}
                className="text-muted-foreground"
              />
            </p>
          )}
          <RatesNote currencies={goalCurrencies} converter={converter} />
        </section>
      )}

      {active.length > 0 && <div className="grid gap-4 sm:grid-cols-2">{active.map(card)}</div>}

      {archived.length > 0 && (
        <section className="grid gap-3">
          <h2 className="text-xl">{t("archivedTitle")}</h2>
          <div className="grid gap-4 sm:grid-cols-2">{archived.map(card)}</div>
        </section>
      )}

      <GoalDialog
        open={dialog !== null}
        goal={dialog?.goal}
        defaultCurrency={user?.currency ?? "MAD"}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <ContributionDialog
        goal={contribution?.goal ?? null}
        kind={contribution?.kind ?? "deposit"}
        onOpenChange={(open) => !open && setContribution(null)}
      />
      <HistoryDialog goal={history} onOpenChange={(open) => !open && setHistory(null)} />
      <DeleteGoalDialog goal={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
