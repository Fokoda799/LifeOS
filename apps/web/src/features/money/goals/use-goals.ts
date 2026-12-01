"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  Contribution,
  ContributionsResponse,
  CreateContributionInput,
  CreateGoalInput,
  Goal,
  GoalsResponse,
  UpdateGoalInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";

export const goalsKey = ["money", "goals"] as const;

export function useGoals() {
  // One request that includes archived goals, so showing them needs no refetch.
  return useQuery({
    queryKey: goalsKey,
    queryFn: () => api<GoalsResponse>("/money/goals?includeArchived=true"),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: goalsKey });
}

export function useCreateGoal() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateGoalInput) =>
      api<Goal>("/money/goals", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateGoal() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateGoalInput }) =>
      api<Goal>(`/money/goals/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteGoal() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/money/goals/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}

/** Newest first. Only fetched while the history dialog is open. */
export function useContributions(goalId: string | null) {
  return useQuery({
    queryKey: [...goalsKey, "contributions", goalId],
    enabled: goalId !== null,
    queryFn: () => api<ContributionsResponse>(`/money/goals/${goalId}/contributions`),
  });
}

export function useAddContribution() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ goalId, input }: { goalId: string; input: CreateContributionInput }) =>
      api<Contribution>(`/money/goals/${goalId}/contributions`, {
        method: "POST",
        body: JSON.stringify(input),
      }),
    onSuccess,
  });
}

export function useRemoveContribution() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ goalId, id }: { goalId: string; id: string }) =>
      api<void>(`/money/goals/${goalId}/contributions/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}
