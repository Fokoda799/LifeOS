"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  CreateTemplateInput,
  TemplatesResponse,
  UpdateTemplateInput,
  WorkoutTemplate,
} from "@lifeos/shared";
import { api } from "@/lib/api";
import { trainingKey } from "./use-exercises";

export const templatesKey = [...trainingKey, "templates"] as const;

export function useTemplates() {
  return useQuery({
    queryKey: templatesKey,
    queryFn: () => api<TemplatesResponse>("/training/templates"),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: trainingKey });
}

export function useCreateTemplate() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateTemplateInput) =>
      api<WorkoutTemplate>("/training/templates", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateTemplate() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateTemplateInput }) =>
      api<WorkoutTemplate>(`/training/templates/${id}`, {
        method: "PATCH",
        body: JSON.stringify(input),
      }),
    onSuccess,
  });
}

export function useDeleteTemplate() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/training/templates/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}
