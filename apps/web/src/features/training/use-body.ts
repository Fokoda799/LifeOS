"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  BodyEntry,
  BodyResponse,
  SaveBodyEntryInput,
  TrainingGoals,
  UpdateTrainingGoalsInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";
import { trainingKey } from "./use-exercises";

export const goalsKey = [...trainingKey, "goals"] as const;
export const bodyKey = [...trainingKey, "body"] as const;

export function useGoals() {
  return useQuery({
    queryKey: goalsKey,
    queryFn: () => api<TrainingGoals>("/training/goals"),
  });
}

export function useSaveGoals() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: UpdateTrainingGoalsInput) =>
      api<TrainingGoals>("/training/goals", { method: "PUT", body: JSON.stringify(input) }),
    onSuccess: (goals) => qc.setQueryData(goalsKey, goals),
  });
}

export function useBody() {
  return useQuery({
    queryKey: bodyKey,
    queryFn: () => api<BodyResponse>("/training/body"),
  });
}

export function useSaveBody() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: SaveBodyEntryInput) =>
      api<BodyEntry>("/training/body", { method: "POST", body: JSON.stringify(input) }),
    onSuccess: () => qc.invalidateQueries({ queryKey: bodyKey }),
  });
}

export function useDeleteBody() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/training/body/${id}`, { method: "DELETE" }),
    onSuccess: () => qc.invalidateQueries({ queryKey: bodyKey }),
  });
}
