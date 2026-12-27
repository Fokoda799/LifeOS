import { z } from "zod";

export const MAX_SESSIONS_PER_USER = 2000;
export const MAX_SESSION_EXERCISES = 30;
export const MAX_SETS_PER_EXERCISE = 30;
/** The most sessions one history request returns (newest first). */
export const SESSIONS_LIST_LIMIT = 100;

const idSchema = z.cuid();
export const sessionIdSchema = idSchema;
export const sessionExerciseIdSchema = idSchema;
export const setIdSchema = idSchema;

const nameSchema = z.string().trim().min(1).max(80);
const notesSchema = z.string().trim().max(1000);

const reps = z.number().int().min(0).max(1000);
const weightKg = z.number().min(0).max(1000);
const durationSeconds = z.number().int().min(0).max(86400);
const distanceMeters = z.number().int().min(0).max(1_000_000);

export const sessionSetSchema = z.object({
  id: z.string(),
  position: z.number().int(),
  reps: reps.nullable(),
  weightKg: weightKg.nullable(),
  durationSeconds: durationSeconds.nullable(),
  distanceMeters: distanceMeters.nullable(),
  /** Only done sets count towards totals and records. */
  done: z.boolean(),
});
export type SessionSet = z.infer<typeof sessionSetSchema>;

export const sessionExerciseSchema = z.object({
  id: z.string(),
  exerciseId: z.string(),
  position: z.number().int(),
  sets: z.array(sessionSetSchema),
});
export type SessionExercise = z.infer<typeof sessionExerciseSchema>;

export const sessionSchema = z.object({
  id: z.string(),
  name: z.string(),
  notes: z.string().nullable(),
  startedAt: z.iso.datetime(),
  /** null while the workout is in progress. */
  endedAt: z.iso.datetime().nullable(),
  exercises: z.array(sessionExerciseSchema),
});
export type Session = z.infer<typeof sessionSchema>;

export const sessionSummarySchema = z.object({
  id: z.string(),
  name: z.string(),
  startedAt: z.iso.datetime(),
  endedAt: z.iso.datetime().nullable(),
  exerciseCount: z.number().int(),
  doneSets: z.number().int(),
  /** Weight x reps over the done sets, in kilograms. */
  volumeKg: z.number(),
});
export type SessionSummary = z.infer<typeof sessionSummarySchema>;

export const sessionsResponseSchema = z.object({
  sessions: z.array(sessionSummarySchema),
  truncated: z.boolean(),
});
export type SessionsResponse = z.infer<typeof sessionsResponseSchema>;

export const startSessionSchema = z.strictObject({
  /** Leave out to use the workout's name (or "Workout" for an empty start, which the web names). */
  name: nameSchema.optional(),
  /** Starts with the workout's exercises and targets filled in. */
  templateId: idSchema.optional(),
});
export type StartSessionInput = z.input<typeof startSessionSchema>;

export const updateSessionSchema = z.strictObject({
  name: nameSchema.optional(),
  notes: notesSchema.nullable().optional(),
  /** true ends the workout now, false puts it back in progress. */
  finished: z.boolean().optional(),
});
export type UpdateSessionInput = z.input<typeof updateSessionSchema>;

export const addSessionExerciseSchema = z.strictObject({ exerciseId: idSchema });
export type AddSessionExerciseInput = z.input<typeof addSessionExerciseSchema>;

export const createSetSchema = z.strictObject({
  reps: reps.nullable().optional(),
  weightKg: weightKg.nullable().optional(),
  durationSeconds: durationSeconds.nullable().optional(),
  distanceMeters: distanceMeters.nullable().optional(),
  done: z.boolean().optional(),
});
export type CreateSetInput = z.input<typeof createSetSchema>;

export const updateSetSchema = createSetSchema;
export type UpdateSetInput = z.input<typeof updateSetSchema>;
