import type { ExerciseKind, Equipment, MuscleGroup } from "./training";

export type CatalogExercise = {
  slug: string;
  muscleGroup: MuscleGroup;
  equipment: Equipment;
  kind: ExerciseKind;
};

const x = (
  slug: string,
  muscleGroup: MuscleGroup,
  equipment: Equipment,
  kind: ExerciseKind,
): CatalogExercise => ({ slug, muscleGroup, equipment, kind });

/** Starter exercises. Names live in the web messages (Training.catalog.<slug>), so they are translated. */
export const EXERCISE_CATALOG: readonly CatalogExercise[] = [
  x("bench_press", "chest", "barbell", "weight_reps"),
  x("incline_dumbbell_press", "chest", "dumbbell", "weight_reps"),
  x("push_up", "chest", "bodyweight", "reps"),
  x("cable_fly", "chest", "cable", "weight_reps"),
  x("pull_up", "back", "bodyweight", "reps"),
  x("barbell_row", "back", "barbell", "weight_reps"),
  x("lat_pulldown", "back", "machine", "weight_reps"),
  x("seated_cable_row", "back", "cable", "weight_reps"),
  x("deadlift", "back", "barbell", "weight_reps"),
  x("overhead_press", "shoulders", "barbell", "weight_reps"),
  x("lateral_raise", "shoulders", "dumbbell", "weight_reps"),
  x("face_pull", "shoulders", "cable", "weight_reps"),
  x("biceps_curl", "arms", "dumbbell", "weight_reps"),
  x("hammer_curl", "arms", "dumbbell", "weight_reps"),
  x("triceps_pushdown", "arms", "cable", "weight_reps"),
  x("triceps_dip", "arms", "bodyweight", "reps"),
  x("squat", "legs", "barbell", "weight_reps"),
  x("leg_press", "legs", "machine", "weight_reps"),
  x("romanian_deadlift", "legs", "barbell", "weight_reps"),
  x("lunge", "legs", "dumbbell", "weight_reps"),
  x("leg_curl", "legs", "machine", "weight_reps"),
  x("leg_extension", "legs", "machine", "weight_reps"),
  x("calf_raise", "legs", "machine", "weight_reps"),
  x("hip_thrust", "legs", "barbell", "weight_reps"),
  x("nordic_curl", "legs", "bodyweight", "reps"),
  x("plank", "core", "bodyweight", "time"),
  x("side_plank", "core", "bodyweight", "time"),
  x("crunch", "core", "bodyweight", "reps"),
  x("hanging_leg_raise", "core", "bodyweight", "reps"),
  x("russian_twist", "core", "bodyweight", "reps"),
  x("running", "cardio", "bodyweight", "distance_time"),
  x("sprints", "cardio", "bodyweight", "distance_time"),
  x("walking", "cardio", "bodyweight", "distance_time"),
  x("cycling", "cardio", "machine", "distance_time"),
  x("rowing_machine", "cardio", "machine", "distance_time"),
  x("swimming", "cardio", "other", "distance_time"),
  x("jump_rope", "cardio", "other", "time"),
  x("burpee", "full_body", "bodyweight", "reps"),
  x("box_jump", "full_body", "bodyweight", "reps"),
  x("kettlebell_swing", "full_body", "other", "weight_reps"),
];

export const CATALOG_SLUGS = EXERCISE_CATALOG.map((e) => e.slug) as [string, ...string[]];
