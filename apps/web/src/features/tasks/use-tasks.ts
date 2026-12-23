"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  CreateProjectInput,
  CreateTaskInput,
  Project,
  ProjectsResponse,
  Task,
  TasksResponse,
  UpdateProjectInput,
  UpdateTaskInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";

/** "all", "inbox" or a project id. */
export type Scope = string;

export const tasksKey = ["tasks"] as const;
export const projectsKey = [...tasksKey, "projects"] as const;
const itemsKey = (scope: Scope) => [...tasksKey, "items", scope] as const;

export function useProjects() {
  // Includes archived ones, so showing them needs no refetch.
  return useQuery({
    queryKey: projectsKey,
    queryFn: () => api<ProjectsResponse>("/tasks/projects"),
  });
}

/** Open and done tasks of one scope in a single request; the view splits them. */
export function useTasks(scope: Scope) {
  const project = scope === "all" ? "" : `&projectId=${scope}`;
  return useQuery({
    queryKey: itemsKey(scope),
    queryFn: () => api<TasksResponse>(`/tasks/items?status=all${project}`),
  });
}

/** Every open task of the user, whatever its project. The Today and Upcoming views split it by day. */
export function useOpenTasks() {
  return useQuery({
    queryKey: [...tasksKey, "items", "open"] as const,
    queryFn: () => api<TasksResponse>("/tasks/items?status=open"),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  // Task changes also move the project counters, so refresh everything under "tasks".
  return () => qc.invalidateQueries({ queryKey: tasksKey });
}

export function useCreateTask() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateTaskInput) =>
      api<Task>("/tasks/items", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateTask() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateTaskInput }) =>
      api<Task>(`/tasks/items/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteTask() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/tasks/items/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}

export function useCreateProject() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateProjectInput) =>
      api<Project>("/tasks/projects", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateProject() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateProjectInput }) =>
      api<Project>(`/tasks/projects/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteProject() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/tasks/projects/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}
