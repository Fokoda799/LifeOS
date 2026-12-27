"use client";

import { useQuery } from "@tanstack/react-query";
import type { ProgressResponse } from "@lifeos/shared";
import { api } from "@/lib/api";
import { sessionsKey } from "./use-sessions";

// Lives under the sessions key, so logging or editing a set refreshes it.
export const progressKey = [...sessionsKey, "progress"] as const;

export function useProgress() {
  return useQuery({
    queryKey: progressKey,
    queryFn: () => api<ProgressResponse>("/training/progress"),
  });
}
