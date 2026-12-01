"use client";

import { useQuery } from "@tanstack/react-query";
import type { CategoryReport, MonthlyReport } from "@lifeos/shared";
import { api } from "@/lib/api";

export const reportsKey = ["money", "reports"] as const;

/** Income and expenses for the `months` months ending at `to` ("YYYY-MM"). */
export function useMonthlyReport(to: string, months = 12) {
  return useQuery({
    queryKey: [...reportsKey, "monthly", to, months],
    queryFn: () => api<MonthlyReport>(`/money/reports/monthly?to=${to}&months=${months}`),
  });
}

/** Totals per category for the date range ("YYYY-MM-DD"). */
export function useCategoryReport(type: "income" | "expense", from: string, to: string) {
  return useQuery({
    queryKey: [...reportsKey, "categories", type, from, to],
    queryFn: () =>
      api<CategoryReport>(`/money/reports/categories?type=${type}&from=${from}&to=${to}`),
  });
}
