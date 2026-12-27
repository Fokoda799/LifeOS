"use client";

import {
  MAX_TEMPLATE_ITEMS,
  MAX_TEMPLATES_PER_USER,
  type Exercise,
  type TemplateItemInput,
  type WorkoutTemplate,
} from "@lifeos/shared";
import { ArrowDown, ArrowUp, Plus, Trash2 } from "lucide-react";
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
import { OptionSelect } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";
import { ApiRequestError } from "@/lib/api";
import { useCreateTemplate, useUpdateTemplate } from "./use-templates";

export function TemplateDialog({
  open,
  template,
  exercises,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  template?: WorkoutTemplate;
  exercises: Exercise[];
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.templates");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="training" className="max-h-[90vh] overflow-y-auto sm:max-w-xl">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {template ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && (
          <TemplateForm
            template={template}
            exercises={exercises}
            onDone={() => onOpenChange(false)}
          />
        )}
      </DialogContent>
    </Dialog>
  );
}

/** Text fields while typing; turned into numbers on save. */
type Row = {
  key: number;
  exerciseId: string;
  sets: string;
  reps: string;
  weightKg: string;
  /** Seconds for a timed exercise, minutes for distance and time. */
  duration: string;
};

const num = (s: string) => (s.trim() === "" ? null : Number(s.replace(",", ".")));

function TemplateForm({
  template,
  exercises,
  onDone,
}: {
  template?: WorkoutTemplate;
  exercises: Exercise[];
  onDone: () => void;
}) {
  const t = useTranslations("Training.templates");
  const tc = useTranslations("Training.exercises");
  const tt = useTranslations("Training");
  const tv = useTranslations("Validation");
  const create = useCreateTemplate();
  const update = useUpdateTemplate();
  const pending = create.isPending || update.isPending;

  const byId = new Map(exercises.map((e) => [e.id, e] as const));
  const kindOf = (id: string) => byId.get(id)?.kind ?? "weight_reps";

  const [rows, setRows] = useState<Row[]>(() =>
    (template?.items ?? []).map((i, index) => ({
      key: index,
      exerciseId: i.exerciseId,
      sets: String(i.sets),
      reps: i.reps === null ? "" : String(i.reps),
      weightKg: i.weightKg === null ? "" : String(i.weightKg),
      duration:
        i.durationSeconds === null
          ? ""
          : String(
              kindOf(i.exerciseId) === "distance_time" ? i.durationSeconds / 60 : i.durationSeconds,
            ),
    })),
  );
  const [keyCounter, setKeyCounter] = useState(rows.length);
  const [name, setName] = useState(template?.name ?? "");
  const [notes, setNotes] = useState(template?.notes ?? "");
  const [missingName, setMissingName] = useState(false);
  const [invalid, setInvalid] = useState(false);

  // Archived exercises are not offered, unless this workout already uses one.
  const used = new Set(rows.map((r) => r.exerciseId));
  const choices = exercises.filter((e) => e.archivedAt === null || used.has(e.id));

  function patch(key: number, change: Partial<Row>) {
    setRows((cur) => cur.map((r) => (r.key === key ? { ...r, ...change } : r)));
  }
  function move(index: number, by: -1 | 1) {
    setRows((cur) => {
      const next = [...cur];
      const [row] = next.splice(index, 1);
      next.splice(index + by, 0, row!);
      return next;
    });
  }
  function addRow() {
    const first = choices[0];
    if (!first) return;
    setRows((cur) => [
      ...cur,
      { key: keyCounter, exerciseId: first.id, sets: "3", reps: "", weightKg: "", duration: "" },
    ]);
    setKeyCounter((k) => k + 1);
  }

  function toItem(r: Row): TemplateItemInput | null {
    const sets = Number(r.sets);
    const reps = num(r.reps);
    const weightKg = num(r.weightKg);
    const duration = num(r.duration);
    const numbers = [reps, weightKg, duration];
    if (!Number.isInteger(sets) || sets < 1 || sets > 20) return null;
    if (numbers.some((n) => n !== null && (Number.isNaN(n) || n < 0))) return null;
    if (reps !== null && (!Number.isInteger(reps) || reps < 1)) return null;
    if (duration !== null && duration <= 0) return null;
    const seconds =
      duration === null
        ? null
        : Math.round(kindOf(r.exerciseId) === "distance_time" ? duration * 60 : duration);
    return { exerciseId: r.exerciseId, sets, reps, weightKg, durationSeconds: seconds };
  }

  function submit(event: React.FormEvent) {
    event.preventDefault();
    setMissingName(name.trim().length === 0);
    const items = rows.map(toItem);
    const bad = items.some((i) => i === null);
    setInvalid(bad);
    if (name.trim().length === 0 || rows.length === 0 || bad) return;
    const callbacks = {
      onSuccess: () => {
        toast.success(t(template ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_TEMPLATES_PER_USER })
            : t("errorSave"),
        ),
    };
    const clean = items as TemplateItemInput[];
    if (template) {
      update.mutate(
        {
          id: template.id,
          input: { name: name.trim(), notes: notes.trim() || null, items: clean },
        },
        callbacks,
      );
    } else {
      create.mutate(
        { name: name.trim(), notes: notes.trim() || undefined, items: clean },
        callbacks,
      );
    }
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="template-name">{t("name")}</Label>
        <Input
          id="template-name"
          dir="auto"
          autoFocus
          autoComplete="off"
          maxLength={80}
          placeholder={t("namePlaceholder")}
          value={name}
          onChange={(e) => setName(e.target.value)}
          aria-invalid={missingName}
        />
        {missingName && (
          <p role="alert" className="text-sm text-destructive">
            {tv("required")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="template-notes">{t("notes")}</Label>
        <Textarea
          id="template-notes"
          dir="auto"
          maxLength={500}
          placeholder={t("notesPlaceholder")}
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
        />
      </div>

      <fieldset className="grid gap-3">
        <legend className="mb-1 text-sm font-bold">{t("exercisesLabel")}</legend>
        {rows.length === 0 && <p className="text-sm text-muted-foreground">{t("noItems")}</p>}
        {rows.map((r, index) => {
          const kind = kindOf(r.exerciseId);
          const label = byId.get(r.exerciseId)?.name ?? "";
          const field = (id: string, text: string, value: string, set: (v: string) => void) => (
            <div className="grid gap-1">
              <Label htmlFor={`${id}-${r.key}`} className="text-xs">
                {text}
              </Label>
              <Input
                id={`${id}-${r.key}`}
                inputMode="decimal"
                dir="ltr"
                value={value}
                onChange={(e) => set(e.target.value)}
              />
            </div>
          );
          return (
            <div key={r.key} className="grid gap-3 rounded-2xl border-2 border-border p-3">
              <div className="flex items-center gap-2">
                <div className="min-w-0 flex-1">
                  <OptionSelect
                    aria-label={t("exerciseAria", { n: index + 1 })}
                    value={r.exerciseId}
                    onValueChange={(v) =>
                      patch(r.key, { exerciseId: v, reps: "", weightKg: "", duration: "" })
                    }
                    options={choices.map((e) => ({ value: e.id, label: e.name }))}
                  />
                </div>
                <button
                  type="button"
                  disabled={index === 0}
                  onClick={() => move(index, -1)}
                  aria-label={t("moveUp", { name: label })}
                  className="grid size-9 place-items-center rounded-lg text-muted-foreground hover:bg-muted disabled:opacity-30"
                >
                  <ArrowUp aria-hidden className="size-4" />
                </button>
                <button
                  type="button"
                  disabled={index === rows.length - 1}
                  onClick={() => move(index, 1)}
                  aria-label={t("moveDown", { name: label })}
                  className="grid size-9 place-items-center rounded-lg text-muted-foreground hover:bg-muted disabled:opacity-30"
                >
                  <ArrowDown aria-hidden className="size-4" />
                </button>
                <button
                  type="button"
                  onClick={() => setRows((cur) => cur.filter((x) => x.key !== r.key))}
                  aria-label={t("removeItem", { name: label })}
                  className="grid size-9 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-destructive"
                >
                  <Trash2 aria-hidden className="size-4" />
                </button>
              </div>
              <div className="grid grid-cols-3 gap-2">
                {field("sets", t("sets"), r.sets, (v) => patch(r.key, { sets: v }))}
                {(kind === "weight_reps" || kind === "reps") &&
                  field("reps", t("reps"), r.reps, (v) => patch(r.key, { reps: v }))}
                {kind === "weight_reps" &&
                  field("weight", t("weightKg"), r.weightKg, (v) => patch(r.key, { weightKg: v }))}
                {kind === "time" &&
                  field("duration", t("seconds"), r.duration, (v) => patch(r.key, { duration: v }))}
                {kind === "distance_time" &&
                  field("duration", t("minutes"), r.duration, (v) => patch(r.key, { duration: v }))}
              </div>
            </div>
          );
        })}
        {invalid && (
          <p role="alert" className="text-sm text-destructive">
            {t("errorNumbers")}
          </p>
        )}
        <Button
          type="button"
          variant="outline"
          className="justify-self-start"
          disabled={rows.length >= MAX_TEMPLATE_ITEMS || choices.length === 0}
          onClick={addRow}
        >
          <Plus aria-hidden />
          {t("addExercise")}
        </Button>
      </fieldset>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {tc("cancel")}
        </Button>
        <Button type="submit" disabled={pending || rows.length === 0}>
          {pending ? tt("templates.saving") : tt("templates.save")}
        </Button>
      </DialogFooter>
    </form>
  );
}
