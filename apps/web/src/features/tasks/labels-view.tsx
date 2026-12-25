"use client";

import type { Label } from "@lifeos/shared";
import { Pencil, Plus, Tag, Trash2 } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";
import { cn } from "@/lib/utils";
import { DeleteLabelDialog } from "./delete-label-dialog";
import { LabelChip } from "./label-chip";
import { LabelDialog } from "./label-dialog";
import { useLabels } from "./use-tasks";

const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

export function LabelsView() {
  const t = useTranslations("Tasks.labels");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useLabels();
  // null = closed, {} = add, { label } = edit
  const [dialog, setDialog] = useState<{ label?: Label } | null>(null);
  const [deleting, setDeleting] = useState<Label | null>(null);
  const labels = data?.labels ?? [];

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <div className="flex gap-2">
          <Button asChild variant="outline">
            <Link href="/tasks">{t("backToTasks")}</Link>
          </Button>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </div>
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

      {data && labels.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Tag aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {labels.length > 0 && (
        <ul className="grid gap-3">
          {labels.map((label) => (
            <li
              key={label.id}
              className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-4"
            >
              <div className="min-w-0 flex-1">
                <LabelChip label={label} className="max-w-full px-3 py-1 text-sm" />
              </div>
              <button
                type="button"
                className={iconButton}
                aria-label={t("editAria", { name: label.name })}
                onClick={() => setDialog({ label })}
              >
                <Pencil aria-hidden className="size-4" />
              </button>
              <button
                type="button"
                className={cn(iconButton, "hover:text-destructive")}
                aria-label={t("deleteAria", { name: label.name })}
                onClick={() => setDeleting(label)}
              >
                <Trash2 aria-hidden className="size-4" />
              </button>
            </li>
          ))}
        </ul>
      )}

      <LabelDialog
        open={dialog !== null}
        label={dialog?.label}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteLabelDialog label={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
