"use client";

import { MUSCLE_GROUPS, type Exercise, type MuscleGroup } from "@lifeos/shared";
import { Archive, ArchiveRestore, Dumbbell, ListPlus, Pencil, Plus, Search } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { cn } from "@/lib/utils";
import { CatalogDialog } from "./catalog-dialog";
import { ExerciseDialog } from "./exercise-dialog";
import { useExercises, useUpdateExercise } from "./use-exercises";

const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";
const chip =
  "inline-flex items-center rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary";

export function ExercisesView() {
  const t = useTranslations("Training.exercises");
  const tt = useTranslations("Training");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useExercises();
  const update = useUpdateExercise();
  const [muscle, setMuscle] = useState<MuscleGroup | "all">("all");
  const [query, setQuery] = useState("");
  const [showArchived, setShowArchived] = useState(false);
  // null = closed, {} = add, { exercise } = edit
  const [dialog, setDialog] = useState<{ exercise?: Exercise } | null>(null);
  const [catalogOpen, setCatalogOpen] = useState(false);

  const all = data?.exercises ?? [];
  const archivedCount = all.filter((e) => e.archivedAt !== null).length;
  const needle = query.trim().toLowerCase();
  const shown = all.filter(
    (e) =>
      (showArchived ? e.archivedAt !== null : e.archivedAt === null) &&
      (muscle === "all" || e.muscleGroup === muscle) &&
      (needle === "" || e.name.toLowerCase().includes(needle)),
  );

  function setArchived(exercise: Exercise, archived: boolean) {
    update.mutate(
      { id: exercise.id, input: { archived } },
      {
        onSuccess: () => toast.success(t(archived ? "toastArchived" : "toastRestored")),
        onError: () => toast.error(t("errorSave")),
      },
    );
  }

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <div className="flex flex-wrap gap-2">
          <Button variant="outline" onClick={() => setCatalogOpen(true)}>
            <ListPlus aria-hidden />
            {t("browse")}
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

      {data && all.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Dumbbell aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <div className="flex flex-wrap gap-2">
            <Button onClick={() => setCatalogOpen(true)}>
              <ListPlus aria-hidden />
              {t("browse")}
            </Button>
            <Button variant="outline" onClick={() => setDialog({})}>
              <Plus aria-hidden />
              {t("add")}
            </Button>
          </div>
        </section>
      )}

      {all.length > 0 && (
        <>
          <div className="relative">
            <Search
              aria-hidden
              className="pointer-events-none absolute start-3 top-1/2 size-4 -translate-y-1/2 text-muted-foreground"
            />
            <Input
              dir="auto"
              className="ps-9"
              aria-label={t("search")}
              placeholder={t("search")}
              value={query}
              onChange={(e) => setQuery(e.target.value)}
            />
          </div>

          <div role="group" aria-label={t("filterLabel")} className="flex flex-wrap gap-2">
            {(["all", ...MUSCLE_GROUPS] as const).map((m) => (
              <button
                key={m}
                type="button"
                aria-pressed={muscle === m}
                onClick={() => setMuscle(m)}
                className={cn(
                  chip,
                  muscle === m
                    ? "border-primary bg-primary/10 text-primary"
                    : "border-border text-muted-foreground hover:bg-muted",
                )}
              >
                {m === "all" ? t("filterAll") : tt(`muscle.${m}`)}
              </button>
            ))}
          </div>

          {shown.length === 0 && <p className="text-muted-foreground">{t("noMatches")}</p>}

          {shown.length > 0 && (
            <ul className="grid gap-2">
              {shown.map((exercise) => (
                <li
                  key={exercise.id}
                  className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-3"
                >
                  <div className="min-w-0 flex-1">
                    <p
                      dir="auto"
                      className={cn(
                        "break-words font-bold",
                        exercise.archivedAt && "text-muted-foreground",
                      )}
                    >
                      {exercise.name}
                    </p>
                    <p className="text-sm text-muted-foreground">
                      {tt(`muscle.${exercise.muscleGroup}`)} ·{" "}
                      {tt(`equipment.${exercise.equipment}`)} · {tt(`kind.${exercise.kind}`)}
                    </p>
                    {exercise.notes && (
                      <p dir="auto" className="mt-0.5 truncate text-sm text-muted-foreground">
                        {exercise.notes}
                      </p>
                    )}
                  </div>
                  <button
                    type="button"
                    className={iconButton}
                    onClick={() => setDialog({ exercise })}
                    aria-label={t("editAria", { name: exercise.name })}
                  >
                    <Pencil aria-hidden className="size-4" />
                  </button>
                  <button
                    type="button"
                    className={iconButton}
                    disabled={update.isPending}
                    onClick={() => setArchived(exercise, exercise.archivedAt === null)}
                    aria-label={
                      exercise.archivedAt === null
                        ? t("archiveAria", { name: exercise.name })
                        : t("restoreAria", { name: exercise.name })
                    }
                  >
                    {exercise.archivedAt === null ? (
                      <Archive aria-hidden className="size-4" />
                    ) : (
                      <ArchiveRestore aria-hidden className="size-4" />
                    )}
                  </button>
                </li>
              ))}
            </ul>
          )}

          {(archivedCount > 0 || showArchived) && (
            <button
              type="button"
              aria-pressed={showArchived}
              onClick={() => setShowArchived((v) => !v)}
              className="justify-self-start text-sm font-bold text-primary hover:underline focus-visible:outline-2 focus-visible:outline-primary"
            >
              {showArchived ? t("hideArchived") : t("showArchived", { count: archivedCount })}
            </button>
          )}
        </>
      )}

      <ExerciseDialog
        open={dialog !== null}
        exercise={dialog?.exercise}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <CatalogDialog open={catalogOpen} owned={all} onOpenChange={setCatalogOpen} />
    </div>
  );
}
