"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  CreateFootballInput,
  FootballEntry,
  FootballResponse,
  UpdateFootballInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";
import { trainingKey } from "./use-exercises";

export const footballKey = [...trainingKey, "football"] as const;

export function useFootball() {
  return useQuery({
    queryKey: footballKey,
    queryFn: () => api<FootballResponse>("/training/football"),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: footballKey });
}

export function useCreateFootball() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateFootballInput) =>
      api<FootballEntry>("/training/football", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateFootball() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateFootballInput }) =>
      api<FootballEntry>(`/training/football/${id}`, {
        method: "PATCH",
        body: JSON.stringify(input),
      }),
    onSuccess,
  });
}

export function useDeleteFootball() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/training/football/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}
