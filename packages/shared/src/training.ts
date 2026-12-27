import { z } from "zod";
import { CATALOG_SLUGS } from "./exercise-catalog";

export const MAX_EXERCISES_PER_USER = 200;

export const MUSCLE_GROUPS = [
  "chest",
  "back",
  "shoulders",
  "arms",
  "legs",
  "core",
  "cardio",
  "full_body",
] as const;
export const muscleGroupSchema = z.enum(MUSCLE_GROUPS);
export type MuscleGroup = z.infer<typeof muscleGroupSchema>;

export const EQUIPMENT = [
  "barbell",
  "dumbbell",
  "machine",
  "cable",
  "bodyweight",
  "band",
  "other",
] as const;
export const equipmentSchema = z.enum(EQUIPMENT);
export type Equipment = z.infer<typeof equipmentSchema>;

/** What a set of this exercise records: weight and reps, reps only, a duration, or distance and time. */
export const EXERCISE_KINDS = ["weight_reps", "reps", "time", "distance_time"] as const;
export const exerciseKindSchema = z.enum(EXERCISE_KINDS);
export type ExerciseKind = z.infer<typeof exerciseKindSchema>;

const idSchema = z.cuid();
export const exerciseIdSchema = idSchema;

const nameSchema = z.string().trim().min(1).max(80);
const notesSchema = z.string().trim().max(500);

export const exerciseSchema = z.object({
  id: z.string(),
  name: z.string(),
  muscleGroup: muscleGroupSchema,
  equipment: equipmentSchema,
  kind: exerciseKindSchema,
  notes: z.string().nullable(),
  /** Set when it was added from the starter list. */
  catalogSlug: z.string().nullable(),
  /** Archived exercises are hidden from pickers but keep their history. */
  archivedAt: z.iso.datetime().nullable(),
  createdAt: z.iso.datetime(),
});
export type Exercise = z.infer<typeof exerciseSchema>;

export const exercisesResponseSchema = z.object({ exercises: z.array(exerciseSchema) });
export type ExercisesResponse = z.infer<typeof exercisesResponseSchema>;

export const createExerciseSchema = z.strictObject({
  name: nameSchema,
  muscleGroup: muscleGroupSchema,
  equipment: equipmentSchema.default("other"),
  kind: exerciseKindSchema.default("weight_reps"),
  notes: notesSchema.optional(),
});
export type CreateExerciseInput = z.input<typeof createExerciseSchema>;

export const updateExerciseSchema = z.strictObject({
  name: nameSchema.optional(),
  muscleGroup: muscleGroupSchema.optional(),
  equipment: equipmentSchema.optional(),
  kind: exerciseKindSchema.optional(),
  /** null or an empty string clears the notes. */
  notes: notesSchema.nullable().optional(),
  archived: z.boolean().optional(),
});
export type UpdateExerciseInput = z.input<typeof updateExerciseSchema>;

/** Adds starter exercises. The web sends each name in the user's language; the rest comes from the catalog. */
export const addCatalogExercisesSchema = z.strictObject({
  items: z
    .array(z.strictObject({ slug: z.enum(CATALOG_SLUGS), name: nameSchema }))
    .min(1)
    .max(50),
});
export type AddCatalogExercisesInput = z.input<typeof addCatalogExercisesSchema>;
