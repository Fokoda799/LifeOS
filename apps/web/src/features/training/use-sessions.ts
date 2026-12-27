"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  AddSessionExerciseInput,
  CreateSetInput,
  Session,
  SessionsResponse,
  StartSessionInput,
  UpdateSessionInput,
  UpdateSetInput,
} from "@lifeos/shared";
import { api } from "@/lib/api";
import { trainingKey } from "./use-exercises";

export const sessionsKey = [...trainingKey, "sessions"] as const;
const sessionKey = (id: string) => [...sessionsKey, "one", id] as const;
const activeKey = [...sessionsKey, "active"] as const;

export function useSessions() {
  return useQuery({
    queryKey: [...sessionsKey, "list"] as const,
    queryFn: () => api<SessionsResponse>("/training/sessions"),
  });
}

/** The workout in progress, if any. */
export function useActiveSession() {
  return useQuery({
    queryKey: activeKey,
    queryFn: () => api<{ session: Session | null }>("/training/sessions/active"),
  });
}

export function useSession(id: string) {
  return useQuery({
    queryKey: sessionKey(id),
    queryFn: () => api<Session>(`/training/sessions/${id}`),
  });
}

/** Every edit answers with the whole workout, so the screen can show it at once. */
function useSessionMutation<V>(id: string, run: (v: V) => Promise<Session>) {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: run,
    onSuccess: (session) => {
      qc.setQueryData(sessionKey(id), session);
      // The history and the "in progress" banner read the same data.
      qc.invalidateQueries({ queryKey: [...sessionsKey, "list"] });
      qc.invalidateQueries({ queryKey: activeKey });
    },
  });
}

export function useStartSession() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: StartSessionInput) =>
      api<Session>("/training/sessions", { method: "POST", body: JSON.stringify(input) }),
    onSuccess: () => qc.invalidateQueries({ queryKey: sessionsKey }),
  });
}

export function useUpdateSession(id: string) {
  return useSessionMutation(id, (input: UpdateSessionInput) =>
    api<Session>(`/training/sessions/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
  );
}

export function useDeleteSession() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/training/sessions/${id}`, { method: "DELETE" }),
    onSuccess: () => qc.invalidateQueries({ queryKey: sessionsKey }),
  });
}

export function useAddSessionExercise(id: string) {
  return useSessionMutation(id, (input: AddSessionExerciseInput) =>
    api<Session>(`/training/sessions/${id}/exercises`, {
      method: "POST",
      body: JSON.stringify(input),
    }),
  );
}

export function useRemoveSessionExercise(id: string) {
  return useSessionMutation(id, (exerciseId: string) =>
    api<Session>(`/training/sessions/${id}/exercises/${exerciseId}`, { method: "DELETE" }),
  );
}

export function useAddSet(id: string) {
  return useSessionMutation(
    id,
    ({ exerciseId, input }: { exerciseId: string; input: CreateSetInput }) =>
      api<Session>(`/training/sessions/${id}/exercises/${exerciseId}/sets`, {
        method: "POST",
        body: JSON.stringify(input),
      }),
  );
}

export function useUpdateSet(id: string) {
  return useSessionMutation(id, ({ setId, input }: { setId: string; input: UpdateSetInput }) =>
    api<Session>(`/training/sessions/${id}/sets/${setId}`, {
      method: "PATCH",
      body: JSON.stringify(input),
    }),
  );
}

export function useRemoveSet(id: string) {
  return useSessionMutation(id, (setId: string) =>
    api<Session>(`/training/sessions/${id}/sets/${setId}`, { method: "DELETE" }),
  );
}
