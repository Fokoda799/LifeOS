import { z } from "zod";
import { exerciseKindSchema, type ExerciseKind } from "./training";

/** The most recent sessions the progress view looks at. */
export const PROGRESS_SESSION_LIMIT = 500;

export const RECORD_TYPES = [
  "maxWeight",
  "est1rm",
  "maxReps",
  "maxSeconds",
  "maxDistance",
  "bestPace",
  "bestTotal",
] as const;
export const recordTypeSchema = z.enum(RECORD_TYPES);
export type RecordType = z.infer<typeof recordTypeSchema>;

export const progressPointSchema = z.object({
  at: z.iso.datetime(),
  /** The best set of that workout, in the exercise's main unit. */
  top: z.number(),
  /** Everything done in that workout added up (kg lifted, reps, seconds or metres). */
  total: z.number(),
});
export type ProgressPoint = z.infer<typeof progressPointSchema>;

export const personalRecordSchema = z.object({
  type: recordTypeSchema,
  value: z.number(),
  at: z.iso.datetime(),
  /** Reps of the set, for a heaviest-weight record. */
  reps: z.number().int().nullable(),
});
export type PersonalRecord = z.infer<typeof personalRecordSchema>;

export const exerciseProgressSchema = z.object({
  exerciseId: z.string(),
  kind: exerciseKindSchema,
  points: z.array(progressPointSchema),
  records: z.array(personalRecordSchema),
});
export type ExerciseProgress = z.infer<typeof exerciseProgressSchema>;

export const progressResponseSchema = z.object({
  /** Exercises with at least one done set, most recently trained first. */
  exercises: z.array(exerciseProgressSchema),
  truncated: z.boolean(),
});
export type ProgressResponse = z.infer<typeof progressResponseSchema>;

export type ProgressSet = {
  done: boolean;
  reps: number | null;
  weightKg: number | null;
  durationSeconds: number | null;
  distanceMeters: number | null;
};
export type ProgressSession = {
  startedAt: Date | string;
  exercises: { exerciseId: string; sets: ProgressSet[] }[];
};

const round1 = (n: number) => Math.round(n * 10) / 10;

/** Epley estimate of the heaviest single rep: weight x (1 + reps / 30). */
export function estimateOneRepMax(weightKg: number, reps: number): number {
  if (weightKg <= 0 || reps <= 0) return 0;
  return round1(reps === 1 ? weightKg : weightKg * (1 + reps / 30));
}

/** Pace needs a real distance, or a few metres in a few seconds looks like a world record. */
const MIN_PACE_METERS = 1000;

type SetScore = {
  top: number;
  total: number;
  weight: number;
  reps: number | null;
  pace: number | null;
};

function scoreSet(kind: ExerciseKind, s: ProgressSet): SetScore {
  const none: SetScore = { top: 0, total: 0, weight: 0, reps: null, pace: null };
  if (!s.done) return none;
  switch (kind) {
    case "weight_reps": {
      const reps = s.reps ?? 0;
      const weight = s.weightKg ?? 0;
      if (reps <= 0 || weight <= 0) return none;
      return {
        top: estimateOneRepMax(weight, reps),
        total: weight * reps,
        weight,
        reps,
        pace: null,
      };
    }
    case "reps": {
      const reps = s.reps ?? 0;
      return { ...none, top: reps, total: reps, reps };
    }
    case "time": {
      const secs = s.durationSeconds ?? 0;
      return { ...none, top: secs, total: secs };
    }
    case "distance_time": {
      const m = s.distanceMeters ?? 0;
      const secs = s.durationSeconds ?? 0;
      const pace = m >= MIN_PACE_METERS && secs > 0 ? secs / (m / 1000) : null;
      return { ...none, top: m, total: m, pace };
    }
  }
}

type Best = { value: number; at: string; reps: number | null };

/**
 * Turns workouts into one chart line and the personal records per exercise.
 * Only done sets count. Records go to the first time a value was reached.
 */
export function buildProgress(
  sessions: ProgressSession[],
  kinds: Record<string, ExerciseKind>,
): ExerciseProgress[] {
  const ordered = [...sessions].sort(
    (a, b) => new Date(a.startedAt).getTime() - new Date(b.startedAt).getTime(),
  );
  type Acc = {
    kind: ExerciseKind;
    points: ProgressPoint[];
    maxWeight?: Best;
    est1rm?: Best;
    maxReps?: Best;
    maxSeconds?: Best;
    maxDistance?: Best;
    bestPace?: Best;
    bestTotal?: Best;
  };
  const acc = new Map<string, Acc>();
  const raise = (cur: Best | undefined, value: number, at: string, reps: number | null) =>
    value > 0 && (!cur || value > cur.value) ? { value, at, reps } : cur;

  for (const session of ordered) {
    const at = new Date(session.startedAt).toISOString();
    for (const ex of session.exercises) {
      const kind = kinds[ex.exerciseId];
      if (!kind) continue;
      let top = 0;
      let total = 0;
      let entry = acc.get(ex.exerciseId);
      const next: Acc = entry ?? { kind, points: [] };
      for (const set of ex.sets) {
        const sc = scoreSet(kind, set);
        top = Math.max(top, sc.top);
        total += sc.total;
        if (kind === "weight_reps") {
          next.maxWeight = raise(next.maxWeight, sc.weight, at, sc.reps);
          next.est1rm = raise(next.est1rm, sc.top, at, sc.reps);
        } else if (kind === "reps") {
          next.maxReps = raise(next.maxReps, sc.top, at, null);
        } else if (kind === "time") {
          next.maxSeconds = raise(next.maxSeconds, sc.top, at, null);
        } else {
          next.maxDistance = raise(next.maxDistance, sc.top, at, null);
          if (sc.pace !== null && (!next.bestPace || sc.pace < next.bestPace.value)) {
            next.bestPace = { value: round1(sc.pace), at, reps: null };
          }
        }
      }
      if (top <= 0 && total <= 0) continue;
      total = round1(total);
      next.points.push({ at, top: round1(top), total });
      next.bestTotal = raise(next.bestTotal, total, at, null);
      if (!entry) {
        entry = next;
        acc.set(ex.exerciseId, entry);
      }
    }
  }

  const order: RecordType[] = [
    "maxWeight",
    "est1rm",
    "maxReps",
    "maxSeconds",
    "maxDistance",
    "bestPace",
    "bestTotal",
  ];
  return [...acc.entries()]
    .map(([exerciseId, a]) => ({
      exerciseId,
      kind: a.kind,
      points: a.points,
      records: order.flatMap((type) => {
        const b = a[type];
        return b ? [{ type, value: b.value, at: b.at, reps: b.reps }] : [];
      }),
    }))
    .sort((x, y) =>
      y.points[y.points.length - 1]!.at.localeCompare(x.points[x.points.length - 1]!.at),
    );
}
