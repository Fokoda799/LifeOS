"use client";

import type { Budget } from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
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
import { monthLabel } from "@/features/money/transactions/period";
import { useRemoveBudget } from "./use-budgets";

/** Ends a budget from the viewed month on. Earlier months keep it, so history is unchanged. */
export function DeleteBudgetDialog({
  budget,
  month,
  onOpenChange,
}: {
  budget: Budget | null;
  /** "YYYY-MM" */
  month: string;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.budgets");
  const locale = useLocale();
  const remove = useRemoveBudget();

  return (
    <Dialog open={!!budget} onOpenChange={onOpenChange}>
      {budget && (
        <DialogContent data-tool="money" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold">{t("removeTitle")}</DialogTitle>
            <DialogDescription>
              {t("removeDescription", { month: monthLabel(month, locale) })}
            </DialogDescription>
          </DialogHeader>
          <DialogFooter>
            <Button variant="outline" onClick={() => onOpenChange(false)}>
              {t("cancel")}
            </Button>
            <Button
              variant="destructive"
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(
                  { id: budget.id, from: month },
                  {
                    onSuccess: () => {
                      toast.success(t("toastRemoved"));
                      onOpenChange(false);
                    },
                    onError: () => toast.error(t("errorRemove")),
                  },
                )
              }
            >
              {t("remove")}
            </Button>
          </DialogFooter>
        </DialogContent>
      )}
    </Dialog>
  );
}
