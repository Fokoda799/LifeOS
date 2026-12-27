"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  CreateHabitInput,
  HabitCheckinInput,
  CreateLabelInput,
  CreateProjectInput,
  CreateTaskInput,
  Habit,
  HabitsResponse,
  Label,
  LabelsResponse,
  Project,
  ProjectsResponse,
  Task,
  TaskSettings,
  TasksResponse,
  UpdateHabitInput,
  UpdateLabelInput,
  UpdateProjectInput,
  UpdateTaskInput,
  UpdateTaskSettingsInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";

/** "all", "inbox" or a project id. */
export type Scope = string;

export const tasksKey = ["tasks"] as const;
export const projectsKey = [...tasksKey, "projects"] as const;
const itemsKey = (scope: Scope, labelId: string | null) =>
  [...tasksKey, "items", scope, labelId] as const;
export const labelsKey = [...tasksKey, "labels"] as const;

export function useProjects() {
  // Includes archived ones, so showing them needs no refetch.
  return useQuery({
    queryKey: projectsKey,
    queryFn: () => api<ProjectsResponse>("/tasks/projects"),
  });
}

/** Open and done tasks of one scope in a single request; the view splits them. */
export function useTasks(scope: Scope, labelId: string | null = null) {
  const project = scope === "all" ? "" : `&projectId=${scope}`;
  const label = labelId ? `&labelId=${labelId}` : "";
  return useQuery({
    queryKey: itemsKey(scope, labelId),
    queryFn: () => api<TasksResponse>(`/tasks/items?status=all${project}${label}`),
  });
}

export function useLabels() {
  return useQuery({
    queryKey: labelsKey,
    queryFn: () => api<LabelsResponse>("/tasks/labels"),
  });
}

/** The subtasks of one task. Only fetched while its edit dialog is open. */
export function useSubtasks(parentId: string | null) {
  return useQuery({
    queryKey: [...tasksKey, "subtasks", parentId] as const,
    enabled: parentId !== null,
    queryFn: () => api<TasksResponse>(`/tasks/items/${parentId}/subtasks`),
  });
}

/** Every open task of the user, whatever its project. The Today and Upcoming views split it by day. */
export function useOpenTasks(enabled = true) {
  return useQuery({
    enabled,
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

export function useCreateLabel() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateLabelInput) =>
      api<Label>("/tasks/labels", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateLabel() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateLabelInput }) =>
      api<Label>(`/tasks/labels/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteLabel() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/tasks/labels/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}

export const taskSettingsKey = [...tasksKey, "settings"] as const;

export function useTaskSettings() {
  return useQuery({
    queryKey: taskSettingsKey,
    queryFn: () => api<TaskSettings>("/tasks/settings"),
  });
}

export function useUpdateTaskSettings() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: UpdateTaskSettingsInput) =>
      api<TaskSettings>("/tasks/settings", { method: "PUT", body: JSON.stringify(input) }),
    onSuccess: (data) => qc.setQueryData(taskSettingsKey, data),
  });
}

export const habitsKey = [...tasksKey, "habits"] as const;

/** `today` is the user's own day (YYYY-MM-DD): streaks depend on their time zone. */
export function useHabits(today: string) {
  return useQuery({
    queryKey: [...habitsKey, today] as const,
    queryFn: () => api<HabitsResponse>(`/tasks/habits?today=${today}`),
  });
}

export function useCreateHabit() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: CreateHabitInput) =>
      api<Habit>("/tasks/habits", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateHabit() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateHabitInput }) =>
      api<Habit>(`/tasks/habits/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteHabit() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/tasks/habits/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}

export function useHabitCheckin() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: HabitCheckinInput }) =>
      api<void>(`/tasks/habits/${id}/checkins`, { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}
