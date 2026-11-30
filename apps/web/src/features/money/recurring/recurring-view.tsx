"use client";

import type { Recurring } from "@lifeos/shared";
import { Plus, Repeat } from "lucide-react";
import { useTranslations } from "next-intl";
import { useEffect, useMemo, useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { useAccounts } from "@/features/money/accounts/use-accounts";
import { useCategories } from "@/features/money/categories/use-categories";
import { DeleteRecurringDialog } from "./delete-recurring-dialog";
import { RecurringDialog } from "./recurring-dialog";
import { RecurringRow } from "./recurring-row";
import { useRecurring, useRunDueRecurring, useUpdateRecurring } from "./use-recurring";

export function RecurringView() {
  const t = useTranslations("Money.recurring");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useRecurring();
  const accountsQuery = useAccounts();
  const categoriesQuery = useCategories();
  const update = useUpdateRecurring();

  // Catch up on anything that came due since the last visit.
  const { mutate: runDue } = useRunDueRecurring();
  useEffect(() => runDue(), [runDue]);

  // null = closed, {} = add, { rule } = edit
  const [dialog, setDialog] = useState<{ rule?: Recurring } | null>(null);
  const [deleting, setDeleting] = useState<Recurring | null>(null);

  const accounts = useMemo(() => accountsQuery.data?.accounts ?? [], [accountsQuery.data]);
  const categories = useMemo(() => categoriesQuery.data?.categories ?? [], [categoriesQuery.data]);
  const accountById = useMemo(() => new Map(accounts.map((a) => [a.id, a])), [accounts]);
  const categoryById = useMemo(() => new Map(categories.map((c) => [c.id, c])), [categories]);

  const rules = data?.recurring ?? [];
  const groups = [
    { key: "active", rules: rules.filter((r) => !r.paused && r.nextRunOn !== null) },
    { key: "paused", rules: rules.filter((r) => r.paused) },
    { key: "ended", rules: rules.filter((r) => !r.paused && r.nextRunOn === null) },
  ].filter((g) => g.rules.length > 0);

  const hasAccounts = accounts.some((a) => a.archivedAt === null);

  function togglePause(rule: Recurring) {
    update.mutate(
      { id: rule.id, input: { paused: !rule.paused } },
      {
        onSuccess: () => toast.success(t(rule.paused ? "toastResumed" : "toastPaused")),
        onError: () => toast.error(t("errorSave")),
      },
    );
  }

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button onClick={() => setDialog({})} disabled={!hasAccounts}>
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

      {data && rules.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Repeat aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">
            {hasAccounts ? t("emptyDescription") : t("needAccount")}
          </p>
          {hasAccounts && (
            <Button onClick={() => setDialog({})}>
              <Plus aria-hidden />
              {t("add")}
            </Button>
          )}
        </section>
      )}

      {groups.map((group) => (
        <section key={group.key} className="grid gap-3">
          <h2 className="text-xl">{t(`groups.${group.key as "active" | "paused" | "ended"}`)}</h2>
          <ul className="grid gap-3">
            {group.rules.map((rule) => (
              <RecurringRow
                key={rule.id}
                rule={rule}
                account={accountById.get(rule.accountId)}
                toAccount={rule.toAccountId ? accountById.get(rule.toAccountId) : undefined}
                category={rule.categoryId ? categoryById.get(rule.categoryId) : undefined}
                onEdit={() => setDialog({ rule })}
                onTogglePause={() => togglePause(rule)}
                onDelete={() => setDeleting(rule)}
              />
            ))}
          </ul>
        </section>
      ))}

      <RecurringDialog
        open={dialog !== null}
        rule={dialog?.rule}
        accounts={accounts}
        categories={categories}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteRecurringDialog rule={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
