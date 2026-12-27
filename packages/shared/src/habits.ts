import { z } from "zod";
import { categoryColorSchema } from "./categories";
import { addDays } from "./task-days";
import { transactionDateSchema } from "./transactions";

export const MAX_HABITS_PER_USER = 30;
/** How far back streaks are counted. A longer run shows as this many days. */
export const HABIT_LOOKBACK_DAYS = 366;
/** How far back a check-in may be added or removed. */
export const HABIT_EDIT_DAYS = 30;
/** How many recent days a habit lists as done, for its week strip. */
export const HABIT_RECENT_DAYS = 14;

const idSchema = z.cuid();
export const habitIdSchema = idSchema;

/** Days of the week a habit is due: 0 = Sunday ... 6 = Saturday. */
export const weekdaySchema = z.number().int().min(0).max(6);
export const habitDaysSchema = z
  .array(weekdaySchema)
  .min(1)
  .max(7)
  .refine((d) => new Set(d).size === d.length, "Days must not repeat");

const nameSchema = z.string().trim().min(1).max(60);

export const habitSchema = z.object({
  id: z.string(),
  name: z.string(),
  color: categoryColorSchema,
  /** Sorted weekdays the habit is due. */
  days: z.array(weekdaySchema),
  /** Scheduled days done in a row, up to today. A pending today does not break it yet. */
  streak: z.number().int().nonnegative(),
  bestStreak: z.number().int().nonnegative(),
  doneToday: z.boolean(),
  /** Days (YYYY-MM-DD) done within the last HABIT_RECENT_DAYS days. */
  recentDone: z.array(transactionDateSchema),
  createdAt: z.iso.datetime(),
});
export type Habit = z.infer<typeof habitSchema>;

export const habitsResponseSchema = z.object({ habits: z.array(habitSchema) });
export type HabitsResponse = z.infer<typeof habitsResponseSchema>;

/** The user's own "today": streaks depend on their time zone, so the browser says which day it is. */
export const listHabitsQuerySchema = z.object({ today: transactionDateSchema });
export type ListHabitsQuery = z.infer<typeof listHabitsQuerySchema>;

export const createHabitSchema = z.strictObject({
  name: nameSchema,
  color: categoryColorSchema.default("green"),
  days: habitDaysSchema.default([0, 1, 2, 3, 4, 5, 6]),
});
export type CreateHabitInput = z.input<typeof createHabitSchema>;

export const updateHabitSchema = z.strictObject({
  name: nameSchema.optional(),
  color: categoryColorSchema.optional(),
  days: habitDaysSchema.optional(),
});
export type UpdateHabitInput = z.input<typeof updateHabitSchema>;

export const habitCheckinSchema = z.strictObject({
  day: transactionDateSchema,
  /** true marks the day done, false clears it. */
  done: z.boolean(),
});
export type HabitCheckinInput = z.input<typeof habitCheckinSchema>;

const weekdayOf = (day: string) => new Date(`${day}T00:00:00Z`).getUTCDay();

/**
 * Streaks of one habit. A day done always counts. A scheduled day not done breaks the run, except
 * today, which is still open. Days off neither break nor extend it.
 */
export function habitStats(
  days: readonly number[],
  doneDays: Iterable<string>,
  today: string,
): { streak: number; bestStreak: number; doneToday: boolean } {
  const done = new Set(doneDays);
  const due = (day: string) => days.includes(weekdayOf(day));
  const start = addDays(today, -(HABIT_LOOKBACK_DAYS - 1));

  let run = 0;
  let best = 0;
  for (let day = start; day <= today; day = addDays(day, 1)) {
    if (done.has(day)) {
      run += 1;
      best = Math.max(best, run);
    } else if (due(day) && day !== today) {
      run = 0;
    }
  }
  // `run` now is the streak: today pending (or off) leaves it standing, a missed scheduled day reset it.
  return { streak: run, bestStreak: best, doneToday: done.has(today) };
}
