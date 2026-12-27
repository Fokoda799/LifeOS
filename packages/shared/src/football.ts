import { z } from "zod";
import { addDays } from "./task-days";
import { transactionDateSchema } from "./transactions";

export const MAX_FOOTBALL_ENTRIES_PER_USER = 5000;
/** The most entries one list request returns (newest first). */
export const FOOTBALL_LIST_LIMIT = 200;

export const FOOTBALL_KINDS = ["team_training", "match", "solo", "other"] as const;
export const footballKindSchema = z.enum(FOOTBALL_KINDS);
export type FootballKind = z.infer<typeof footballKindSchema>;

const idSchema = z.cuid();
export const footballIdSchema = idSchema;

const duration = z.number().int().min(1).max(600);
/** How hard it felt, 1 (very easy) to 10 (maximal effort). */
const intensity = z.number().int().min(1).max(10);
const distance = z.number().min(0).max(100);
const notes = z.string().trim().max(500);

export const footballEntrySchema = z.object({
  id: z.string(),
  date: transactionDateSchema,
  kind: footballKindSchema,
  durationMinutes: z.number().int(),
  intensity: z.number().int(),
  distanceKm: z.number().nullable(),
  notes: z.string().nullable(),
  /** Minutes x intensity: one number for how much the session cost. Computed. */
  load: z.number().int(),
  createdAt: z.iso.datetime(),
});
export type FootballEntry = z.infer<typeof footballEntrySchema>;

export const footballResponseSchema = z.object({
  entries: z.array(footballEntrySchema),
  truncated: z.boolean(),
});
export type FootballResponse = z.infer<typeof footballResponseSchema>;

export const createFootballSchema = z.strictObject({
  date: transactionDateSchema,
  kind: footballKindSchema,
  durationMinutes: duration,
  intensity,
  distanceKm: distance.nullable().optional(),
  notes: notes.optional(),
});
export type CreateFootballInput = z.input<typeof createFootballSchema>;

export const updateFootballSchema = z.strictObject({
  date: transactionDateSchema.optional(),
  kind: footballKindSchema.optional(),
  durationMinutes: duration.optional(),
  intensity: intensity.optional(),
  distanceKm: distance.nullable().optional(),
  /** null or an empty string clears the notes. */
  notes: notes.nullable().optional(),
});
export type UpdateFootballInput = z.input<typeof updateFootballSchema>;

/** The Monday of the week a day is in (weeks run Monday to Sunday). */
export function weekStart(day: string): string {
  const weekday = new Date(`${day}T00:00:00Z`).getUTCDay(); // 0 = Sunday
  return addDays(day, -((weekday + 6) % 7));
}

export type FootballWeek = {
  /** The Monday. */
  weekStart: string;
  sessions: number;
  minutes: number;
  load: number;
  distanceKm: number;
};

/** The last `count` weeks up to the one containing `today`, oldest first, with empty weeks included. */
export function footballWeeks(
  entries: readonly Pick<FootballEntry, "date" | "durationMinutes" | "load" | "distanceKm">[],
  today: string,
  count: number,
): FootballWeek[] {
  const current = weekStart(today);
  const weeks = new Map<string, FootballWeek>();
  for (let i = count - 1; i >= 0; i--) {
    const start = addDays(current, -7 * i);
    weeks.set(start, { weekStart: start, sessions: 0, minutes: 0, load: 0, distanceKm: 0 });
  }
  for (const e of entries) {
    const week = weeks.get(weekStart(e.date));
    if (!week) continue;
    week.sessions += 1;
    week.minutes += e.durationMinutes;
    week.load += e.load;
    week.distanceKm = Math.round((week.distanceKm + (e.distanceKm ?? 0)) * 10) / 10;
  }
  return [...weeks.values()];
}
