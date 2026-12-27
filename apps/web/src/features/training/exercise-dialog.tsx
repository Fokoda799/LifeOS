"use client";

import {
  EQUIPMENT,
  EXERCISE_KINDS,
  MAX_EXERCISES_PER_USER,
  MUSCLE_GROUPS,
  type Equipment,
  type Exercise,
  type ExerciseKind,
  type MuscleGroup,
} from "@lifeos/shared";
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
import { useCreateExercise, useUpdateExercise } from "./use-exercises";

export function ExerciseDialog({
  open,
  exercise,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  exercise?: Exercise;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.exercises");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="training" className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {exercise ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && <ExerciseForm exercise={exercise} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function ExerciseForm({ exercise, onDone }: { exercise?: Exercise; onDone: () => void }) {
  const t = useTranslations("Training.exercises");
  const tt = useTranslations("Training");
  const tv = useTranslations("Validation");
  const create = useCreateExercise();
  const update = useUpdateExercise();
  const pending = create.isPending || update.isPending;

  const [name, setName] = useState(exercise?.name ?? "");
  const [muscle, setMuscle] = useState<MuscleGroup>(exercise?.muscleGroup ?? "chest");
  const [equipment, setEquipment] = useState<Equipment>(exercise?.equipment ?? "other");
  const [kind, setKind] = useState<ExerciseKind>(exercise?.kind ?? "weight_reps");
  const [notes, setNotes] = useState(exercise?.notes ?? "");
  const [missingName, setMissingName] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    if (name.trim().length === 0) {
      setMissingName(true);
      return;
    }
    const callbacks = {
      onSuccess: () => {
        toast.success(t(exercise ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_EXERCISES_PER_USER })
            : t("errorSave"),
        ),
    };
    const input = {
      name: name.trim(),
      muscleGroup: muscle,
      equipment,
      kind,
    };
    if (exercise)
      update.mutate(
        { id: exercise.id, input: { ...input, notes: notes.trim() || null } },
        callbacks,
      );
    else create.mutate({ ...input, notes: notes.trim() || undefined }, callbacks);
  }

  return (
    <form noValidate className="grid gap-4" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="exercise-name">{t("name")}</Label>
        <Input
          id="exercise-name"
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
        <Label htmlFor="exercise-muscle">{t("muscle")}</Label>
        <OptionSelect
          id="exercise-muscle"
          value={muscle}
          onValueChange={(v) => setMuscle(v as MuscleGroup)}
          options={MUSCLE_GROUPS.map((m) => ({ value: m, label: tt(`muscle.${m}`) }))}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="exercise-equipment">{t("equipment")}</Label>
        <OptionSelect
          id="exercise-equipment"
          value={equipment}
          onValueChange={(v) => setEquipment(v as Equipment)}
          options={EQUIPMENT.map((e) => ({ value: e, label: tt(`equipment.${e}`) }))}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="exercise-kind">{t("kind")}</Label>
        <OptionSelect
          id="exercise-kind"
          value={kind}
          onValueChange={(v) => setKind(v as ExerciseKind)}
          options={EXERCISE_KINDS.map((k) => ({ value: k, label: tt(`kind.${k}`) }))}
        />
        <p className="text-sm text-muted-foreground">{t("kindHint")}</p>
      </div>

      <div className="grid gap-2">
        <Label htmlFor="exercise-notes">{t("notes")}</Label>
        <Textarea
          id="exercise-notes"
          dir="auto"
          maxLength={500}
          placeholder={t("notesPlaceholder")}
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
        />
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={pending}>
          {pending ? t("saving") : t("save")}
        </Button>
      </DialogFooter>
    </form>
  );
}
