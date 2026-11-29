"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import type { Budget, BudgetHistory, BudgetsResponse, SetBudgetInput } from "@lifeos/shared";
import { api } from "@/lib/api";

export const budgetsKey = ["money", "budgets"] as const;

/** `month` is "YYYY-MM". */
export function useBudgets(month: string) {
  return useQuery({
    queryKey: [...budgetsKey, "list", month],
    queryFn: () => api<BudgetsResponse>(`/money/budgets?month=${month}`),
  });
}

/** Limit, spent and leftover for the last six months up to `month`. */
export function useBudgetHistory(month: string) {
  return useQuery({
    queryKey: [...budgetsKey, "history", month],
    queryFn: () => api<BudgetHistory>(`/money/budgets/history?month=${month}&months=6`),
  });
}

function useRefresh() {
  const qc = useQueryClient();
  return () => qc.invalidateQueries({ queryKey: budgetsKey });
}

export function useSetBudget() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (input: SetBudgetInput) =>
      api<Budget>("/money/budgets", { method: "PUT", body: JSON.stringify(input) }),
    onSuccess,
  });
}

/** Ends the budget from `from` ("YYYY-MM") onwards. Earlier months keep it. */
export function useRemoveBudget() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ id, from }: { id: string; from: string }) =>
      api<void>(`/money/budgets/${id}?from=${from}`, { method: "DELETE" }),
    onSuccess,
  });
}
