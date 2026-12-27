"use client";

import type { Exercise, ExerciseKind, Session, SessionExercise, SessionSet } from "@lifeos/shared";
import { Check, ChevronLeft, Plus, Trash2, X } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { useEffect, useState } from "react";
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
import { OptionSelect } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";
import { Link, useRouter } from "@/i18n/navigation";
import { cn } from "@/lib/utils";
import { useExercises } from "./use-exercises";
import {
  useAddSessionExercise,
  useAddSet,
  useDeleteSession,
  useRemoveSessionExercise,
  useRemoveSet,
  useSession,
  useUpdateSession,
  useUpdateSet,
} from "./use-sessions";

const clock = (ms: number) => {
  const total = Math.max(0, Math.floor(ms / 1000));
  const h = Math.floor(total / 3600);
  const m = String(Math.floor((total % 3600) / 60)).padStart(2, "0");
  const s = String(total % 60).padStart(2, "0");
  return h > 0 ? `${h}:${m}:${s}` : `${m}:${s}`;
};

/** Counts up while the workout is in progress, stops at the end time once finished. */
function Elapsed({ session }: { session: Session }) {
  const [now, setNow] = useState(() => Date.now());
  useEffect(() => {
    if (session.endedAt) return;
    const timer = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(timer);
  }, [session.endedAt]);
  const end = session.endedAt ? new Date(session.endedAt).getTime() : now;
  return <bdi className="tabular-nums">{clock(end - new Date(session.startedAt).getTime())}</bdi>;
}

const num = (s: string) => (s.trim() === "" ? null : Number(s.replace(",", ".")));
const show = (n: number | null) => (n === null ? "" : String(n));

type Values = {
  reps: number | null;
  weightKg: number | null;
  durationSeconds: number | null;
  distanceMeters: number | null;
};

function SetRow({
  set,
  index,
  kind,
  onSave,
  onDelete,
}: {
  set: SessionSet;
  index: number;
  kind: ExerciseKind;
  onSave: (input: Partial<Values> & { done?: boolean }) => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Training.sessions");
  const [reps, setReps] = useState(show(set.reps));
  const [weight, setWeight] = useState(show(set.weightKg));
  // Seconds for a timed exercise; kilometres and minutes for distance and time.
  const [seconds, setSeconds] = useState(show(set.durationSeconds));
  const [km, setKm] = useState(
    set.distanceMeters === null ? "" : String(set.distanceMeters / 1000),
  );
  const [minutes, setMinutes] = useState(
    set.durationSeconds === null ? "" : String(Math.round((set.durationSeconds / 60) * 10) / 10),
  );

  function current(): Values | null {
    const r = num(reps);
    const w = num(weight);
    const sec = num(seconds);
    const k = num(km);
    const min = num(minutes);
    if ([r, w, sec, k, min].some((n) => n !== null && (Number.isNaN(n) || n < 0))) return null;
    if (r !== null && !Number.isInteger(r)) return null;
    return {
      reps: kind === "weight_reps" || kind === "reps" ? r : null,
      weightKg: kind === "weight_reps" ? w : null,
      durationSeconds:
        kind === "time"
          ? sec === null
            ? null
            : Math.round(sec)
          : kind === "distance_time"
            ? min === null
              ? null
              : Math.round(min * 60)
            : null,
      distanceMeters: kind === "distance_time" ? (k === null ? null : Math.round(k * 1000)) : null,
    };
  }

  function save(extra: { done?: boolean } = {}) {
    const values = current();
    if (!values) {
      toast.error(t("errorNumbers"));
      return;
    }
    const same =
      values.reps === set.reps &&
      values.weightKg === set.weightKg &&
      values.durationSeconds === set.durationSeconds &&
      values.distanceMeters === set.distanceMeters;
    if (same && extra.done === undefined) return;
    onSave({ ...values, ...extra });
  }

  const input = (label: string, value: string, setValue: (v: string) => void) => (
    <Input
      aria-label={t("fieldAria", { field: label, n: index + 1 })}
      inputMode="decimal"
      dir="ltr"
      className="h-10 min-w-0 px-2 text-center"
      placeholder={label}
      value={value}
      onChange={(e) => setValue(e.target.value)}
      onBlur={() => save()}
    />
  );

  return (
    <li
      className={cn(
        "grid grid-cols-[2rem_1fr_auto_auto] items-center gap-2 rounded-xl p-1",
        set.done && "bg-primary/10",
      )}
    >
      <span className="text-center text-sm font-extrabold text-muted-foreground">{index + 1}</span>
      <div className="grid grid-cols-2 gap-2">
        {kind === "weight_reps" && (
          <>
            {input(t("kg"), weight, setWeight)}
            {input(t("reps"), reps, setReps)}
          </>
        )}
        {kind === "reps" && input(t("reps"), reps, setReps)}
        {kind === "time" && input(t("sec"), seconds, setSeconds)}
        {kind === "distance_time" && (
          <>
            {input(t("km"), km, setKm)}
            {input(t("min"), minutes, setMinutes)}
          </>
        )}
      </div>
      <button
        type="button"
        role="checkbox"
        aria-checked={set.done}
        aria-label={t("doneAria", { n: index + 1 })}
        onClick={() => save({ done: !set.done })}
        className={cn(
          "grid size-10 place-items-center rounded-full border-2 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
          set.done
            ? "border-primary bg-primary text-primary-foreground"
            : "border-border text-transparent hover:border-primary",
        )}
      >
        <Check aria-hidden className="size-5" />
      </button>
      <button
        type="button"
        onClick={onDelete}
        aria-label={t("removeSetAria", { n: index + 1 })}
        className="grid size-9 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-destructive focus-visible:outline-2 focus-visible:outline-primary"
      >
        <X aria-hidden className="size-4" />
      </button>
    </li>
  );
}

function ExerciseCard({
  entry,
  exercise,
  sessionId,
}: {
  entry: SessionExercise;
  exercise?: Exercise;
  sessionId: string;
}) {
  const t = useTranslations("Training.sessions");
  const tt = useTranslations("Training");
  const kind = exercise?.kind ?? "weight_reps";
  const updateSet = useUpdateSet(sessionId);
  const addSet = useAddSet(sessionId);
  const removeSet = useRemoveSet(sessionId);
  const removeExercise = useRemoveSessionExercise(sessionId);
  const fail = () => toast.error(t("errorSave"));
  const last = entry.sets[entry.sets.length - 1];

  return (
    <section className="grid gap-2 rounded-2xl border-2 border-border bg-card p-4">
      <div className="flex items-center gap-2">
        <div className="min-w-0 flex-1">
          <h2 dir="auto" className="break-words text-lg font-extrabold">
            {exercise?.name ?? t("missingExercise")}
          </h2>
          <p className="text-sm text-muted-foreground">{tt(`kind.${kind}`)}</p>
        </div>
        <button
          type="button"
          onClick={() => removeExercise.mutate(entry.id, { onError: fail })}
          aria-label={t("removeExerciseAria", { name: exercise?.name ?? "" })}
          className="grid size-9 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-destructive focus-visible:outline-2 focus-visible:outline-primary"
        >
          <Trash2 aria-hidden className="size-4" />
        </button>
      </div>
      {entry.sets.length > 0 && (
        <div
          aria-hidden
          className="grid grid-cols-[2rem_1fr_5.5rem] gap-2 px-1 text-center text-xs font-bold text-muted-foreground"
        >
          <span>#</span>
          <span className="grid grid-cols-2 gap-2">
            {kind === "weight_reps" && (
              <>
                <span>{t("kg")}</span>
                <span>{t("reps")}</span>
              </>
            )}
            {kind === "reps" && <span>{t("reps")}</span>}
            {kind === "time" && <span>{t("sec")}</span>}
            {kind === "distance_time" && (
              <>
                <span>{t("km")}</span>
                <span>{t("min")}</span>
              </>
            )}
          </span>
        </div>
      )}
      {entry.sets.length > 0 && (
        <ul className="grid gap-1">
          {entry.sets.map((set, index) => (
            <SetRow
              key={set.id}
              set={set}
              index={index}
              kind={kind}
              onSave={(input) => updateSet.mutate({ setId: set.id, input }, { onError: fail })}
              onDelete={() => removeSet.mutate(set.id, { onError: fail })}
            />
          ))}
        </ul>
      )}
      <Button
        type="button"
        variant="outline"
        className="justify-self-start"
        disabled={addSet.isPending}
        onClick={() =>
          addSet.mutate(
            {
              exerciseId: entry.id,
              // A new set starts like the one before it.
              input: last
                ? {
                    reps: last.reps,
                    weightKg: last.weightKg,
                    durationSeconds: last.durationSeconds,
                    distanceMeters: last.distanceMeters,
                  }
                : {},
            },
            { onError: fail },
          )
        }
      >
        <Plus aria-hidden />
        {t("addSet")}
      </Button>
    </section>
  );
}

export function SessionLogger({ id }: { id: string }) {
  const t = useTranslations("Training.sessions");
  const tc = useTranslations("Common");
  const tx = useTranslations("Training.exercises");
  const format = useFormatter();
  const router = useRouter();
  const session = useSession(id);
  const exercises = useExercises();
  const update = useUpdateSession(id);
  const addExercise = useAddSessionExercise(id);
  const remove = useDeleteSession();
  const [name, setName] = useState<string | null>(null);
  const [notes, setNotes] = useState<string | null>(null);
  const [pick, setPick] = useState("");
  const [confirmDelete, setConfirmDelete] = useState(false);

  const data = session.data;
  const all = exercises.data?.exercises ?? [];
  const byId = new Map(all.map((e) => [e.id, e] as const));
  const choices = all.filter((e) => e.archivedAt === null);
  const fail = () => toast.error(t("errorSave"));

  if (session.isPending) return <p className="text-muted-foreground">{tc("loading")}</p>;
  if (session.isError || !data) {
    return (
      <div className="flex flex-wrap items-center gap-3">
        <p role="alert" className="text-destructive">
          {t("errorLoad")}
        </p>
        <Button variant="outline" size="sm" onClick={() => session.refetch()}>
          {tc("retry")}
        </Button>
      </div>
    );
  }

  const doneSets = data.exercises.flatMap((e) => e.sets).filter((s) => s.done);
  const volume = doneSets.reduce((sum, s) => sum + (s.weightKg ?? 0) * (s.reps ?? 0), 0);
  const finished = data.endedAt !== null;
  const chosen = pick || choices[0]?.id || "";

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <Button asChild variant="outline" size="sm">
          <Link href="/training/sessions">
            <ChevronLeft aria-hidden className="rtl:rotate-180" />
            {t("back")}
          </Link>
        </Button>
        <div className="flex gap-2">
          <Button variant="outline" size="sm" onClick={() => setConfirmDelete(true)}>
            <Trash2 aria-hidden />
            {t("delete")}
          </Button>
          {finished ? (
            <Button
              variant="outline"
              size="sm"
              onClick={() => update.mutate({ finished: false }, { onError: fail })}
            >
              {t("reopen")}
            </Button>
          ) : (
            <Button
              onClick={() =>
                update.mutate(
                  { finished: true },
                  {
                    onSuccess: () => {
                      toast.success(t("toastFinished"));
                      router.push("/training/sessions");
                    },
                    onError: fail,
                  },
                )
              }
            >
              {t("finish")}
            </Button>
          )}
        </div>
      </div>

      <section className="grid gap-3 rounded-2xl border-2 border-border bg-card p-4">
        <Input
          dir="auto"
          aria-label={t("nameAria")}
          className="text-lg font-extrabold"
          maxLength={80}
          value={name ?? data.name}
          onChange={(e) => setName(e.target.value)}
          onBlur={() => {
            const next = (name ?? data.name).trim();
            setName(null);
            if (next && next !== data.name) update.mutate({ name: next }, { onError: fail });
          }}
        />
        <p className="flex flex-wrap gap-x-6 gap-y-1 text-sm font-bold text-muted-foreground">
          <span>
            {format.dateTime(new Date(data.startedAt), { dateStyle: "medium", timeStyle: "short" })}
          </span>
          <span aria-label={t("elapsedAria")}>
            <Elapsed session={data} />
          </span>
          <span>{t("doneSets", { count: doneSets.length })}</span>
          <span>{t("volume", { kg: Math.round(volume) })}</span>
        </p>
      </section>

      {data.exercises.length === 0 && <p className="text-muted-foreground">{t("noExercises")}</p>}
      {data.exercises.map((entry) => (
        <ExerciseCard
          key={entry.id}
          entry={entry}
          exercise={byId.get(entry.exerciseId)}
          sessionId={id}
        />
      ))}

      <section className="flex flex-wrap items-end gap-2 rounded-2xl border-2 border-dashed border-border p-4">
        <div className="grid min-w-48 flex-1 gap-1">
          <label htmlFor="add-exercise" className="text-sm font-bold">
            {t("addExerciseLabel")}
          </label>
          <OptionSelect
            id="add-exercise"
            value={chosen}
            onValueChange={setPick}
            disabled={choices.length === 0}
            options={choices.map((e) => ({ value: e.id, label: e.name }))}
          />
        </div>
        <Button
          disabled={!chosen || addExercise.isPending}
          onClick={() => addExercise.mutate({ exerciseId: chosen }, { onError: fail })}
        >
          <Plus aria-hidden />
          {t("addExercise")}
        </Button>
        {choices.length === 0 && (
          <p className="basis-full text-sm text-muted-foreground">
            {t("needExercises")}{" "}
            <Link href="/training" className="font-bold text-primary hover:underline">
              {tx("add")}
            </Link>
          </p>
        )}
      </section>

      <div className="grid gap-2">
        <label htmlFor="session-notes" className="text-sm font-bold">
          {t("notes")}
        </label>
        <Textarea
          id="session-notes"
          dir="auto"
          maxLength={1000}
          placeholder={t("notesPlaceholder")}
          value={notes ?? data.notes ?? ""}
          onChange={(e) => setNotes(e.target.value)}
          onBlur={() => {
            const next = (notes ?? data.notes ?? "").trim();
            setNotes(null);
            if (next !== (data.notes ?? ""))
              update.mutate({ notes: next || null }, { onError: fail });
          }}
        />
      </div>

      <Dialog open={confirmDelete} onOpenChange={setConfirmDelete}>
        <DialogContent data-tool="training" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold" dir="auto">
              {t("deleteTitle", { name: data.name })}
            </DialogTitle>
            <DialogDescription>{t("deleteDescription")}</DialogDescription>
          </DialogHeader>
          <DialogFooter>
            <Button variant="outline" onClick={() => setConfirmDelete(false)}>
              {tx("cancel")}
            </Button>
            <Button
              variant="destructive"
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(id, {
                  onSuccess: () => {
                    toast.success(t("toastDeleted"));
                    router.push("/training/sessions");
                  },
                  onError: () => toast.error(t("errorDelete")),
                })
              }
            >
              {t("deleteConfirm")}
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </div>
  );
}
