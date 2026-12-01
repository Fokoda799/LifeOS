"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type {
  CreateRecurringInput,
  Recurring,
  RecurringList,
  RunRecurringResult,
  UpdateRecurringInput,
} from "@lifeos/shared";
import { accountsKey } from "@/features/money/accounts/use-accounts";
import { budgetsKey } from "@/features/money/budgets/use-budgets";
import { reportsKey } from "@/features/money/reports/use-reports";
import { transactionsKey } from "@/features/money/transactions/use-transactions";
import { api } from "@/lib/api";

export const recurringKey = ["money", "recurring"] as const;

export function useRecurring() {
  return useQuery({
    queryKey: recurringKey,
    queryFn: () => api<RecurringList>("/money/recurring"),
  });
}

function useRefreshRules() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: recurringKey });
}

export function useCreateRecurring() {
  const onSuccess = useRefreshRules();
  return useMutation({
    mutationFn: (input: CreateRecurringInput) =>
      api<Recurring>("/money/recurring", { method: "POST", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useUpdateRecurring() {
  const onSuccess = useRefreshRules();
  return useMutation({
    mutationFn: ({ id, input }: { id: string; input: UpdateRecurringInput }) =>
      api<Recurring>(`/money/recurring/${id}`, { method: "PATCH", body: JSON.stringify(input) }),
    onSuccess,
  });
}

export function useDeleteRecurring() {
  const onSuccess = useRefreshRules();
  return useMutation({
    mutationFn: (id: string) => api<void>(`/money/recurring/${id}`, { method: "DELETE" }),
    onSuccess,
  });
}

/**
 * Asks the API to create whatever is due now, so nothing waits for the daily job. When it
 * created something, everything that shows transactions is refetched.
 */
export function useRunDueRecurring() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: () => api<RunRecurringResult>("/money/recurring/run", { method: "POST" }),
    onSuccess: ({ created }) => {
      if (created === 0) return;
      return Promise.all([
        qc.invalidateQueries({ queryKey: recurringKey }),
        qc.invalidateQueries({ queryKey: transactionsKey }),
        qc.invalidateQueries({ queryKey: accountsKey }),
        qc.invalidateQueries({ queryKey: budgetsKey }),
        qc.invalidateQueries({ queryKey: reportsKey }),
      ]);
    },
  });
}
