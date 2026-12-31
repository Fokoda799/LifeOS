import { z } from "zod";
import { transactionDateSchema } from "./transactions";

export const MAX_BODY_ENTRIES_PER_USER = 5000;
/** The most body entries one list request returns (newest first). */
export const BODY_LIST_LIMIT = 365;
export const MAX_WEEKLY_GOAL = 14;

const idSchema = z.cuid();
export const bodyEntryIdSchema = idSchema;

const weightKg = z.number().min(20).max(400);
const bodyFatPct = z.number().min(1).max(70);
const waistCm = z.number().min(30).max(250);
const perWeek = z.number().int().min(1).max(MAX_WEEKLY_GOAL);

/** Weekly targets. A null goal means "no goal set". */
export const trainingGoalsSchema = z.object({
  workoutsPerWeek: perWeek.nullable(),
  footballPerWeek: perWeek.nullable(),
  targetWeightKg: weightKg.nullable(),
});
export type TrainingGoals = z.infer<typeof trainingGoalsSchema>;

export const updateTrainingGoalsSchema = z.strictObject({
  workoutsPerWeek: perWeek.nullable(),
  footballPerWeek: perWeek.nullable(),
  targetWeightKg: weightKg.nullable(),
});
export type UpdateTrainingGoalsInput = z.input<typeof updateTrainingGoalsSchema>;

export const bodyEntrySchema = z.object({
  id: z.string(),
  date: transactionDateSchema,
  weightKg: z.number(),
  bodyFatPct: z.number().nullable(),
  waistCm: z.number().nullable(),
  createdAt: z.iso.datetime(),
});
export type BodyEntry = z.infer<typeof bodyEntrySchema>;

export const bodyResponseSchema = z.object({
  entries: z.array(bodyEntrySchema),
  truncated: z.boolean(),
});
export type BodyResponse = z.infer<typeof bodyResponseSchema>;

/** One entry per day: logging a date that already has one replaces it. */
export const saveBodyEntrySchema = z.strictObject({
  date: transactionDateSchema,
  weightKg,
  bodyFatPct: bodyFatPct.nullable().optional(),
  waistCm: waistCm.nullable().optional(),
});
export type SaveBodyEntryInput = z.input<typeof saveBodyEntrySchema>;
