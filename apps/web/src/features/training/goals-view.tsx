"use client";

import {
  MAX_BODY_ENTRIES_PER_USER,
  MAX_WEEKLY_GOAL,
  addDays,
  localDay,
  weekStart,
  type BodyEntry,
  type TrainingGoals,
} from "@lifeos/shared";
import { Trash2 } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { ApiRequestError } from "@/lib/api";
import { LineChart } from "./line-chart";
import { useBody, useDeleteBody, useGoals, useSaveBody, useSaveGoals } from "./use-body";
import { useFootball } from "./use-football";
import { useSessions } from "./use-sessions";

const CHART_POINTS = 90;
const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

const parse = (v: string) => Number(v.trim().replace(",", "."));

function Bar({ label, done, goal }: { label: string; done: number; goal: number | null }) {
  const t = useTranslations("Training.goals");
  const pct = goal ? Math.min(100, Math.round((done / goal) * 100)) : 0;
  return (
    <div className="grid gap-2 rounded-2xl border-2 border-border bg-card p-4">
      <div className="flex items-baseline justify-between gap-3">
        <p className="font-bold">{label}</p>
        <p className="text-sm font-bold tabular-nums text-muted-foreground">
          {goal ? t("progress", { done, goal }) : t("noGoal", { done })}
        </p>
      </div>
      {goal ? (
        <div
          role="progressbar"
          aria-label={label}
          aria-valuemin={0}
          aria-valuemax={goal}
          aria-valuenow={Math.min(done, goal)}
          className="h-3 overflow-hidden rounded-full bg-muted"
        >
          <div
            className="h-full rounded-full bg-primary transition-[width]"
            style={{ width: `${pct}%` }}
          />
        </div>
      ) : null}
      {goal !== null && done >= goal && (
        <p className="text-sm font-bold text-primary">{t("reached")}</p>
      )}
    </div>
  );
}

function GoalsForm({ goals }: { goals: TrainingGoals }) {
  const t = useTranslations("Training.goals");
  const save = useSaveGoals();
  const [workouts, setWorkouts] = useState(goals.workoutsPerWeek?.toString() ?? "");
  const [football, setFootball] = useState(goals.footballPerWeek?.toString() ?? "");
  const [target, setTarget] = useState(goals.targetWeightKg?.toString() ?? "");
  const [invalid, setInvalid] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const week = (v: string) => (v.trim() === "" ? null : parse(v));
    const w = week(workouts);
    const f = week(football);
    const g = week(target);
    const badWeek = (n: number | null) =>
      n !== null && (!Number.isInteger(n) || n < 1 || n > MAX_WEEKLY_GOAL);
    if (badWeek(w) || badWeek(f) || (g !== null && (Number.isNaN(g) || g < 20 || g > 400))) {
      setInvalid(true);
      return;
    }
    setInvalid(false);
    save.mutate(
      { workoutsPerWeek: w, footballPerWeek: f, targetWeightKg: g },
      {
        onSuccess: () => toast.success(t("toastSaved")),
        onError: () => toast.error(t("errorSave")),
      },
    );
  }

  return (
    <form
      noValidate
      onSubmit={submit}
      className="grid gap-4 rounded-2xl border-2 border-border p-4"
    >
      <h3 className="text-lg font-extrabold">{t("editTitle")}</h3>
      <div className="grid gap-3 sm:grid-cols-3">
        <div className="grid gap-2">
          <Label htmlFor="goal-workouts">{t("workoutsLabel")}</Label>
          <Input
            id="goal-workouts"
            inputMode="numeric"
            dir="ltr"
            placeholder={t("none")}
            value={workouts}
            onChange={(e) => setWorkouts(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="goal-football">{t("footballLabel")}</Label>
          <Input
            id="goal-football"
            inputMode="numeric"
            dir="ltr"
            placeholder={t("none")}
            value={football}
            onChange={(e) => setFootball(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="goal-target">{t("targetLabel")}</Label>
          <Input
            id="goal-target"
            inputMode="decimal"
            dir="ltr"
            placeholder={t("none")}
            value={target}
            onChange={(e) => setTarget(e.target.value)}
          />
        </div>
      </div>
      {invalid && (
        <p role="alert" className="text-sm text-destructive">
          {t("errorNumbers", { max: MAX_WEEKLY_GOAL })}
        </p>
      )}
      <div>
        <Button type="submit" disabled={save.isPending}>
          {save.isPending ? t("saving") : t("save")}
        </Button>
      </div>
    </form>
  );
}

function BodyForm() {
  const t = useTranslations("Training.goals");
  const save = useSaveBody();
  const [date, setDate] = useState(() => localDay(new Date()));
  const [weight, setWeight] = useState("");
  const [fat, setFat] = useState("");
  const [waist, setWaist] = useState("");
  const [invalid, setInvalid] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const weightKg = parse(weight);
    const bodyFatPct = fat.trim() === "" ? null : parse(fat);
    const waistCm = waist.trim() === "" ? null : parse(waist);
    const outside = (n: number | null, lo: number, hi: number) =>
      n !== null && (Number.isNaN(n) || n < lo || n > hi);
    if (
      !date ||
      outside(weightKg, 20, 400) ||
      outside(bodyFatPct, 1, 70) ||
      outside(waistCm, 30, 250)
    ) {
      setInvalid(true);
      return;
    }
    setInvalid(false);
    save.mutate(
      { date, weightKg, bodyFatPct, waistCm },
      {
        onSuccess: () => {
          toast.success(t("toastBodySaved"));
          setWeight("");
          setFat("");
          setWaist("");
        },
        onError: (error) =>
          toast.error(
            error instanceof ApiRequestError && error.status === 409
              ? t("errorBodyLimit", { max: MAX_BODY_ENTRIES_PER_USER })
              : t("errorSave"),
          ),
      },
    );
  }

  return (
    <form
      noValidate
      onSubmit={submit}
      className="grid gap-4 rounded-2xl border-2 border-border p-4"
    >
      <div className="grid grid-cols-2 gap-3 sm:grid-cols-4">
        <div className="grid gap-2">
          <Label htmlFor="body-date">{t("date")}</Label>
          <Input
            id="body-date"
            type="date"
            dir="ltr"
            max={localDay(new Date())}
            value={date}
            onChange={(e) => setDate(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="body-weight">{t("weight")}</Label>
          <Input
            id="body-weight"
            inputMode="decimal"
            dir="ltr"
            value={weight}
            onChange={(e) => setWeight(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="body-fat">{t("bodyFat")}</Label>
          <Input
            id="body-fat"
            inputMode="decimal"
            dir="ltr"
            placeholder={t("optional")}
            value={fat}
            onChange={(e) => setFat(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="body-waist">{t("waist")}</Label>
          <Input
            id="body-waist"
            inputMode="decimal"
            dir="ltr"
            placeholder={t("optional")}
            value={waist}
            onChange={(e) => setWaist(e.target.value)}
          />
        </div>
      </div>
      <p className="text-sm text-muted-foreground">{t("bodyHint")}</p>
      {invalid && (
        <p role="alert" className="text-sm text-destructive">
          {t("errorBodyNumbers")}
        </p>
      )}
      <div>
        <Button type="submit" disabled={save.isPending}>
          {save.isPending ? t("saving") : t("logBody")}
        </Button>
      </div>
    </form>
  );
}

function Stat({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded-2xl border-2 border-border bg-card p-3 text-center">
      <p className="text-2xl font-extrabold tabular-nums">{value}</p>
      <p className="text-xs font-bold text-muted-foreground">{label}</p>
    </div>
  );
}

function BodyHistory({ entries }: { entries: BodyEntry[] }) {
  const t = useTranslations("Training.goals");
  const format = useFormatter();
  const remove = useDeleteBody();
  return (
    <ul className="grid gap-2">
      {entries.slice(0, 30).map((e) => {
        const date = format.dateTime(new Date(`${e.date}T00:00:00`), { dateStyle: "medium" });
        return (
          <li
            key={e.id}
            className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card px-4 py-2"
          >
            <div className="min-w-0 flex-1">
              <p className="font-bold">
                {t("kg", { value: format.number(e.weightKg, { maximumFractionDigits: 1 }) })}
                <span className="ms-2 text-sm font-normal text-muted-foreground">{date}</span>
              </p>
              {(e.bodyFatPct !== null || e.waistCm !== null) && (
                <p className="text-sm text-muted-foreground">
                  {[
                    e.bodyFatPct !== null && t("fatValue", { value: e.bodyFatPct }),
                    e.waistCm !== null && t("cmValue", { value: e.waistCm }),
                  ]
                    .filter(Boolean)
                    .join(" · ")}
                </p>
              )}
            </div>
            <button
              type="button"
              className={iconButton}
              aria-label={t("deleteAria", { date })}
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(e.id, {
                  onSuccess: () => toast.success(t("toastBodyDeleted")),
                  onError: () => toast.error(t("errorDelete")),
                })
              }
            >
              <Trash2 aria-hidden className="size-4" />
            </button>
          </li>
        );
      })}
    </ul>
  );
}

export function GoalsView() {
  const t = useTranslations("Training.goals");
  const tc = useTranslations("Common");
  const format = useFormatter();
  const goals = useGoals();
  const sessions = useSessions();
  const football = useFootball();
  const body = useBody();

  const today = localDay(new Date());
  const monday = weekStart(today);
  const workoutsDone = (sessions.data?.sessions ?? []).filter(
    (s) => s.doneSets > 0 && localDay(new Date(s.startedAt)) >= monday,
  ).length;
  const footballDone = (football.data?.entries ?? []).filter((e) => e.date >= monday).length;

  const entries = body.data?.entries ?? [];
  const asc = [...entries].reverse();
  const latest = entries[0];
  const monthAgo = addDays(today, -30);
  const baseline = asc.find((e) => e.date >= monthAgo && e.id !== latest?.id);
  const change = latest && baseline ? latest.weightKg - baseline.weightKg : null;
  const target = goals.data?.targetWeightKg ?? null;
  const kg = (v: number) => t("kg", { value: format.number(v, { maximumFractionDigits: 1 }) });
  const signed = (v: number) =>
    t("kg", { value: format.number(v, { maximumFractionDigits: 1, signDisplay: "exceptZero" }) });
  const dateLabel = (iso: string) =>
    format.dateTime(new Date(`${iso.slice(0, 10)}T00:00:00`), { dateStyle: "medium" });
  const points = asc
    .slice(-CHART_POINTS)
    .map((e) => ({ at: `${e.date}T00:00:00.000Z`, value: e.weightKg }));

  const failed = goals.isError || body.isError;
  const loading = goals.isPending || body.isPending;

  return (
    <div className="mx-auto grid max-w-3xl gap-8">
      <p className="max-w-xl text-muted-foreground">{t("description")}</p>

      {loading && <p className="text-muted-foreground">{tc("loading")}</p>}
      {failed && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button
            variant="outline"
            size="sm"
            onClick={() => {
              void goals.refetch();
              void body.refetch();
            }}
          >
            {tc("retry")}
          </Button>
        </div>
      )}

      {goals.data && (
        <section aria-labelledby="week-title" className="grid gap-3">
          <h2 id="week-title" className="text-xl">
            {t("thisWeek")}
          </h2>
          <div className="grid gap-3 sm:grid-cols-2">
            <Bar label={t("workoutsLabel")} done={workoutsDone} goal={goals.data.workoutsPerWeek} />
            <Bar label={t("footballLabel")} done={footballDone} goal={goals.data.footballPerWeek} />
          </div>
          <p className="text-sm text-muted-foreground">{t("weekHint")}</p>
          <GoalsForm
            key={`${goals.data.workoutsPerWeek}-${goals.data.footballPerWeek}-${goals.data.targetWeightKg}`}
            goals={goals.data}
          />
        </section>
      )}

      {body.data && (
        <section aria-labelledby="body-title" className="grid gap-3">
          <h2 id="body-title" className="text-xl">
            {t("bodyTitle")}
          </h2>
          <BodyForm />
          {entries.length === 0 ? (
            <p className="text-muted-foreground">{t("bodyEmpty")}</p>
          ) : (
            <>
              <div className="grid grid-cols-2 gap-3 sm:grid-cols-3">
                <Stat label={t("statLatest")} value={kg(latest!.weightKg)} />
                <Stat label={t("statChange")} value={change === null ? "–" : signed(change)} />
                <Stat
                  label={t("statToTarget")}
                  value={target === null ? "–" : signed(latest!.weightKg - target)}
                />
              </div>
              {points.length > 0 && (
                <div className="rounded-2xl border-2 border-border bg-card p-3">
                  <LineChart
                    points={points}
                    label={t("chartAria", {
                      count: points.length,
                      first: kg(points[0]!.value),
                      last: kg(points[points.length - 1]!.value),
                    })}
                    fmt={kg}
                    dateLabel={dateLabel}
                  />
                </div>
              )}
              <h3 className="text-lg font-extrabold">{t("history")}</h3>
              <BodyHistory entries={entries} />
              {body.data.truncated && (
                <p className="text-sm text-muted-foreground">{t("truncated")}</p>
              )}
            </>
          )}
        </section>
      )}
    </div>
  );
}
