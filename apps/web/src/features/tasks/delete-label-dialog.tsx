"use client";

import type { Label } from "@lifeos/shared";
import { useTranslations } from "next-intl";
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
import { useDeleteLabel } from "./use-tasks";

export function DeleteLabelDialog({
  label,
  onOpenChange,
}: {
  label: Label | null;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks.labels");
  const tc = useTranslations("Tasks");
  const remove = useDeleteLabel();

  return (
    <Dialog open={!!label} onOpenChange={onOpenChange}>
      {label && (
        <DialogContent data-tool="tasks" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold" dir="auto">
              {t("deleteTitle", { name: label.name })}
            </DialogTitle>
            <DialogDescription>{t("deleteDescription")}</DialogDescription>
          </DialogHeader>
          <DialogFooter>
            <Button variant="outline" onClick={() => onOpenChange(false)}>
              {tc("cancel")}
            </Button>
            <Button
              variant="destructive"
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(label.id, {
                  onSuccess: () => {
                    toast.success(t("toastDeleted"));
                    onOpenChange(false);
                  },
                  onError: () => toast.error(t("errorDelete")),
                })
              }
            >
              {t("delete")}
            </Button>
          </DialogFooter>
        </DialogContent>
      )}
    </Dialog>
  );
}
