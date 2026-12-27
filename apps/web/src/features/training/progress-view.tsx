"use client";

import {
  type ExerciseKind,
  type ExerciseProgress,
  type PersonalRecord,
  type RecordType,
} from "@lifeos/shared";
import { Trophy } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { Link } from "@/i18n/navigation";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { OptionSelect } from "@/components/ui/select";
import { cn } from "@/lib/utils";
import { useExercises } from "./use-exercises";
import { useProgress } from "./use-progress";

const NEW_DAYS = 14;
const MAX_POINTS = 60;
const W = 600;
const H = 220;
const PAD = { left: 56, right: 16, top: 16, bottom: 28 };

type Metric = "top" | "total";

function clock(totalSeconds: number) {
  const s = Math.round(totalSeconds);
  const m = Math.floor(s / 60);
  const r = String(s % 60).padStart(2, "0");
  if (m < 60) return `${m}:${r}`;
  return `${Math.floor(m / 60)}:${String(m % 60).padStart(2, "0")}:${r}`;
}

function Chart({
  points,
  label,
  fmt,
  dateLabel,
}: {
  points: { at: string; value: number }[];
  label: string;
  fmt: (v: number) => string;
  dateLabel: (iso: string) => string;
}) {
  const times = points.map((p) => new Date(p.at).getTime());
  const t0 = Math.min(...times);
  const t1 = Math.max(...times);
  const values = points.map((p) => p.value);
  let lo = Math.min(...values);
  let hi = Math.max(...values);
  if (hi === lo) {
    lo = Math.max(0, lo - 1);
    hi = hi + 1;
  }
  const pad = (hi - lo) * 0.1;
  lo = Math.max(0, lo - pad);
  hi += pad;
  const x = (t: number) =>
    t1 === t0
      ? (PAD.left + W - PAD.right) / 2
      : PAD.left + ((t - t0) / (t1 - t0)) * (W - PAD.left - PAD.right);
  const y = (v: number) => PAD.top + (1 - (v - lo) / (hi - lo)) * (H - PAD.top - PAD.bottom);
  const line = points.map((p, i) => `${x(times[i]!)},${y(p.value)}`).join(" ");
  const ticks = [hi, (hi + lo) / 2, lo];
  return (
    <div dir="ltr" className="overflow-x-auto">
      <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-label={label} className="min-w-[420px] w-full">
        {ticks.map((v) => (
          <g key={v}>
            <line
              x1={PAD.left}
              x2={W - PAD.right}
              y1={y(v)}
              y2={y(v)}
              className="stroke-border"
              strokeDasharray="4 4"
            />
            <text
              x={PAD.left - 8}
              y={y(v) + 4}
              textAnchor="end"
              className="fill-muted-foreground text-[11px] font-bold"
            >
              {fmt(v)}
            </text>
          </g>
        ))}
        {points.length > 1 && (
          <polyline
            points={line}
            fill="none"
            strokeWidth={3}
            strokeLinejoin="round"
            strokeLinecap="round"
            className="stroke-primary"
          />
        )}
        {points.map((p, i) => (
          <circle
            key={`${p.at}-${i}`}
            cx={x(times[i]!)}
            cy={y(p.value)}
            r={4.5}
            className="fill-primary"
          >
            <title>{`${dateLabel(p.at)}: ${fmt(p.value)}`}</title>
          </circle>
        ))}
        <text x={PAD.left} y={H - 6} className="fill-muted-foreground text-[11px] font-bold">
          {dateLabel(points[0]!.at)}
        </text>
        {points.length > 1 && (
          <text
            x={W - PAD.right}
            y={H - 6}
            textAnchor="end"
            className="fill-muted-foreground text-[11px] font-bold"
          >
            {dateLabel(points[points.length - 1]!.at)}
          </text>
        )}
      </svg>
    </div>
  );
}

function ProgressDetail({ progress, name }: { progress: ExerciseProgress; name: string }) {
  const t = useTranslations("Training.progress");
  const format = useFormatter();
  const [metric, setMetric] = useState<Metric>("top");
  const [now] = useState(() => Date.now());
  const kind: ExerciseKind = progress.kind;

  const num = (v: number) => format.number(v, { maximumFractionDigits: 1 });
  const fmt = (v: number) => {
    switch (kind) {
      case "weight_reps":
        return t("kg", { value: num(v) });
      case "reps":
        return t("reps", { count: Math.round(v) });
      case "time":
        return clock(v);
      case "distance_time":
        return t("km", { value: format.number(v / 1000, { maximumFractionDigits: 2 }) });
    }
  };
  const fmtRecord = (r: PersonalRecord) => {
    if (r.type === "maxWeight") return t("heaviest", { kg: num(r.value), reps: r.reps ?? 0 });
    if (r.type === "bestPace") return t("perKm", { pace: clock(r.value) });
    return fmt(r.value);
  };
  const recordLabel = (type: RecordType) =>
    type === "bestTotal" ? t(`recordBestTotal.${kind}`) : t(`record.${type}`);
  const dateLabel = (iso: string) => format.dateTime(new Date(iso), { dateStyle: "medium" });

  const shown = progress.points.slice(-MAX_POINTS);
  const chartPoints = shown.map((p) => ({ at: p.at, value: p[metric] }));
  const cutoff = now - NEW_DAYS * 86_400_000;

  return (
    <div className="grid gap-6">
      <section aria-labelledby="pr-title" className="grid gap-3">
        <h2 id="pr-title" className="text-xl">
          {t("records")}
        </h2>
        <ul className="grid gap-3 sm:grid-cols-2">
          {progress.records.map((r) => (
            <li
              key={r.type}
              className="flex items-start gap-3 rounded-2xl border-2 border-border bg-card p-4"
            >
              <span className="grid size-10 shrink-0 place-items-center rounded-xl bg-primary/10 text-primary">
                <Trophy aria-hidden className="size-5" />
              </span>
              <div className="min-w-0">
                <p className="text-xs font-bold text-muted-foreground">{recordLabel(r.type)}</p>
                <p className="text-xl font-extrabold tabular-nums">{fmtRecord(r)}</p>
                <p className="text-xs text-muted-foreground">
                  {dateLabel(r.at)}
                  {new Date(r.at).getTime() >= cutoff && (
                    <span className="ms-2 rounded-full bg-primary px-2 py-0.5 text-[10px] font-extrabold uppercase text-primary-foreground">
                      {t("newBadge")}
                    </span>
                  )}
                </p>
              </div>
            </li>
          ))}
        </ul>
      </section>

      <section aria-labelledby="chart-title" className="grid gap-3">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <h2 id="chart-title" className="text-xl">
            {t("chartTitle", { name })}
          </h2>
          <div role="group" aria-label={t("metricLabel")} className="flex gap-1">
            {(["top", "total"] as const).map((m) => (
              <button
                key={m}
                type="button"
                aria-pressed={metric === m}
                onClick={() => setMetric(m)}
                className={cn(
                  "h-9 rounded-lg border-2 px-3 text-sm font-bold focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                  metric === m
                    ? "border-primary bg-primary text-primary-foreground"
                    : "border-border text-muted-foreground hover:bg-muted",
                )}
              >
                {t(`metric.${m}.${kind}`)}
              </button>
            ))}
          </div>
        </div>
        <div className="rounded-2xl border-2 border-border bg-card p-3">
          <Chart
            points={chartPoints}
            label={t("chartAria", {
              name,
              count: chartPoints.length,
              first: fmt(chartPoints[0]!.value),
              last: fmt(chartPoints[chartPoints.length - 1]!.value),
            })}
            fmt={fmt}
            dateLabel={dateLabel}
          />
        </div>
        <p className="text-sm text-muted-foreground">{t(`hint.${kind}`)}</p>
      </section>
    </div>
  );
}

export function ProgressView() {
  const t = useTranslations("Training.progress");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useProgress();
  const exercises = useExercises();
  const [picked, setPicked] = useState("");

  const names = new Map((exercises.data?.exercises ?? []).map((e) => [e.id, e.name]));
  const list = data?.exercises ?? [];
  const current = list.find((e) => e.exerciseId === picked) ?? list[0];

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("description")}</p>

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

      {data && list.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Trophy aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button asChild>
            <Link href="/training/sessions">{t("goSessions")}</Link>
          </Button>
        </section>
      )}

      {data && current && (
        <>
          <div className="grid max-w-sm gap-1">
            <label htmlFor="progress-exercise" className="text-sm font-bold">
              {t("exerciseLabel")}
            </label>
            <OptionSelect
              id="progress-exercise"
              value={current.exerciseId}
              onValueChange={setPicked}
              options={list.map((e) => ({
                value: e.exerciseId,
                label: names.get(e.exerciseId) ?? t("unknownExercise"),
              }))}
            />
          </div>
          <ProgressDetail
            key={current.exerciseId}
            progress={current}
            name={names.get(current.exerciseId) ?? t("unknownExercise")}
          />
          {data.truncated && <p className="text-sm text-muted-foreground">{t("truncated")}</p>}
        </>
      )}
    </div>
  );
}
