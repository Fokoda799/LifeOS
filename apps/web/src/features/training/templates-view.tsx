"use client";

import type { Exercise, TemplateItem, WorkoutTemplate } from "@lifeos/shared";
import { ClipboardList, Pencil, Plus, Trash2 } from "lucide-react";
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
import { Link } from "@/i18n/navigation";
import { TemplateDialog } from "./template-dialog";
import { useExercises } from "./use-exercises";
import { useDeleteTemplate, useTemplates } from "./use-templates";

const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

function Summary({ item, exercise }: { item: TemplateItem; exercise?: Exercise }) {
  const t = useTranslations("Training.templates");
  const kind = exercise?.kind ?? "weight_reps";
  let target = "";
  if (kind === "weight_reps" || kind === "reps") {
    target = t("summarySetsReps", { sets: item.sets, reps: item.reps ?? "–" });
    if (kind === "weight_reps" && item.weightKg !== null) {
      target += ` · ${t("summaryKg", { kg: item.weightKg })}`;
    }
  } else if (kind === "time") {
    target = t("summarySetsSeconds", { sets: item.sets, seconds: item.durationSeconds ?? "–" });
  } else {
    target = t("summaryMinutes", {
      sets: item.sets,
      minutes: item.durationSeconds === null ? "–" : Math.round(item.durationSeconds / 60),
    });
  }
  return (
    <li className="flex items-baseline justify-between gap-3 text-sm">
      <span dir="auto" className="min-w-0 truncate font-bold">
        {exercise?.name ?? t("missingExercise")}
      </span>
      <bdi className="shrink-0 text-muted-foreground">{target}</bdi>
    </li>
  );
}

function DeleteTemplateDialog({
  template,
  onOpenChange,
}: {
  template: WorkoutTemplate | null;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.templates");
  const tc = useTranslations("Training.exercises");
  const remove = useDeleteTemplate();
  return (
    <Dialog open={!!template} onOpenChange={onOpenChange}>
      {template && (
        <DialogContent data-tool="training" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold" dir="auto">
              {t("deleteTitle", { name: template.name })}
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
                remove.mutate(template.id, {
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

export function TemplatesView() {
  const t = useTranslations("Training.templates");
  const tc = useTranslations("Common");
  const templates = useTemplates();
  const exercises = useExercises();
  // null = closed, {} = add, { template } = edit
  const [dialog, setDialog] = useState<{ template?: WorkoutTemplate } | null>(null);
  const [deleting, setDeleting] = useState<WorkoutTemplate | null>(null);

  const all = exercises.data?.exercises ?? [];
  const byId = new Map(all.map((e) => [e.id, e] as const));
  const list = templates.data?.templates ?? [];
  const noExercises = exercises.data && all.filter((e) => e.archivedAt === null).length === 0;

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button disabled={!!noExercises} onClick={() => setDialog({})}>
          <Plus aria-hidden />
          {t("add")}
        </Button>
      </div>

      {noExercises && (
        <p className="rounded-2xl border-2 border-dashed border-border bg-card p-4 text-muted-foreground">
          {t("needExercises")}{" "}
          <Link href="/training" className="font-bold text-primary hover:underline">
            {t("goToExercises")}
          </Link>
        </p>
      )}

      {templates.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
      {templates.isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => templates.refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {templates.data && list.length === 0 && !noExercises && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <ClipboardList aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {list.length > 0 && (
        <ul className="grid gap-3">
          {list.map((template) => (
            <li
              key={template.id}
              className="grid gap-3 rounded-2xl border-2 border-border bg-card p-4"
            >
              <div className="flex items-start gap-2">
                <div className="min-w-0 flex-1">
                  <h2 dir="auto" className="break-words text-lg font-extrabold">
                    {template.name}
                  </h2>
                  <p className="text-sm text-muted-foreground">
                    {t("exerciseCount", { count: template.items.length })}
                  </p>
                  {template.notes && (
                    <p dir="auto" className="mt-0.5 text-sm text-muted-foreground">
                      {template.notes}
                    </p>
                  )}
                </div>
                <button
                  type="button"
                  className={iconButton}
                  onClick={() => setDialog({ template })}
                  aria-label={t("editAria", { name: template.name })}
                >
                  <Pencil aria-hidden className="size-4" />
                </button>
                <button
                  type="button"
                  className={iconButton}
                  onClick={() => setDeleting(template)}
                  aria-label={t("deleteAria", { name: template.name })}
                >
                  <Trash2 aria-hidden className="size-4" />
                </button>
              </div>
              <ul className="grid gap-1.5 border-t-2 border-border pt-3">
                {template.items.map((item) => (
                  <Summary key={item.id} item={item} exercise={byId.get(item.exerciseId)} />
                ))}
              </ul>
            </li>
          ))}
        </ul>
      )}

      <TemplateDialog
        open={dialog !== null}
        template={dialog?.template}
        exercises={all}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteTemplateDialog
        template={deleting}
        onOpenChange={(open) => !open && setDeleting(null)}
      />
    </div>
  );
}
