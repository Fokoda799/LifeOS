"use client";

import type { Goal } from "@lifeos/shared";
import { Trash2 } from "lucide-react";
import { useLocale, useTranslations } from "next-intl";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Amount } from "@/features/money/shared/amount";
import { dayLabel } from "@/features/money/transactions/period";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { useContributions, useRemoveContribution } from "./use-goals";

export function HistoryDialog({
  goal,
  onOpenChange,
}: {
  goal: Goal | null;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.goals");
  const tc = useTranslations("Common");
  const locale = useLocale();
  const { data, isPending, isError } = useContributions(goal?.id ?? null);
  const remove = useRemoveContribution();

  return (
    <Dialog open={!!goal} onOpenChange={onOpenChange}>
      {goal && (
        <DialogContent data-tool="money" className="max-h-[90dvh] overflow-y-auto sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold">
              {t("historyTitle", { name: goal.name })}
            </DialogTitle>
            <DialogDescription>{t("historyDescription")}</DialogDescription>
          </DialogHeader>

          {isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
          {isError && (
            <p role="alert" className="text-destructive">
              {t("errorLoad")}
            </p>
          )}
          {data && data.contributions.length === 0 && (
            <p className="text-muted-foreground">{t("historyEmpty")}</p>
          )}

          {data && data.contributions.length > 0 && (
            <ul className="grid gap-2">
              {data.contributions.map((c) => (
                <li
                  key={c.id}
                  className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-3"
                >
                  <div className="min-w-0 flex-1">
                    <p className="font-bold">
                      {t(c.kind === "deposit" ? "kindDeposit" : "kindWithdrawal")}
                    </p>
                    <p dir="auto" className="truncate text-sm text-muted-foreground">
                      {dayLabel(c.date, locale)}
                      {c.note ? ` · ${c.note}` : ""}
                    </p>
                  </div>
                  <Amount
                    minor={c.kind === "withdrawal" ? `-${c.amount}` : c.amount}
                    currency={goal.currency}
                    className={cn(
                      "font-extrabold",
                      c.kind === "deposit" ? "text-income" : "text-expense",
                    )}
                  />
                  <Button
                    variant="ghost"
                    size="icon-sm"
                    aria-label={t("removeContribution")}
                    disabled={remove.isPending}
                    onClick={() =>
                      remove.mutate(
                        { goalId: goal.id, id: c.id },
                        {
                          onSuccess: () => toast.success(t("toastEntryRemoved")),
                          onError: (e) =>
                            toast.error(
                              e instanceof ApiRequestError && e.status === 409
                                ? t("errorRemoveEntry")
                                : t("errorSave"),
                            ),
                        },
                      )
                    }
                  >
                    <Trash2 aria-hidden />
                  </Button>
                </li>
              ))}
            </ul>
          )}
        </DialogContent>
      )}
    </Dialog>
  );
}
