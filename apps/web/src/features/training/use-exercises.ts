"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  AddCatalogExercisesInput,
  CreateExerciseInput,
  Exercise,
  ExercisesResponse,
  UpdateExerciseInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";

export const trainingKey = ["training"] as const;
export const exercisesKey = [...trainingKey, "exercises"] as const;

export function useExercises() {
  return useQuery({
    queryKey: exercisesKey,
    queryFn: () => api<ExercisesResponse>("/training/exercises"),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: trainingKey });
}

export function useCreateExercise() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateExerciseInput) =>
      api<Exercise>("/training/exercises", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateExercise() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateExerciseInput }) =>
      api<Exercise>(`/training/exercises/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useAddCatalogExercises() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: AddCatalogExercisesInput) =>
      api<ExercisesResponse>("/training/exercises/catalog", {
        method: "POST",
        body: JSON.stringify(input),
      }),
    onSuccess,
  });
}
