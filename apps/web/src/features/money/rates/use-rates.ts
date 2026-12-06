"use client";

import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import {
  makeConverter,
  type Converter,
  type ExchangeRate,
  type RatesResponse,
  type SetRateInput,
} from "@lifeos/shared";
import { useMemo } from "react";
import { budgetsKey } from "@/features/money/budgets/use-budgets";
import { api } from "@/lib/api";

export const ratesKey = ["money", "rates"] as const;

export function useRates() {
  return useQuery({
    queryKey: ratesKey,
    queryFn: () => api<RatesResponse>("/money/rates"),
  });
}

/** Converts into the main currency with the rates you set. Null while they load. */
export function useConverter(): Converter | null {
  const { data } = useRates();
  return useMemo(() => (data ? makeConverter(data.base, data.rates) : null), [data]);
}

function useRefresh() {
  const qc = useQueryClient();
  // Budgets count other-currency spending at these rates.
  return () =>
    Promise.all([
      qc.invalidateQueries({ queryKey: ratesKey }),
      qc.invalidateQueries({ queryKey: budgetsKey }),
    ]);
}

export function useSetRate() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: ({ currency, ...input }: SetRateInput & { currency: string }) =>
      api<ExchangeRate>(`/money/rates/${currency}`, {
        method: "PUT",
        body: JSON.stringify(input),
      }),
    onSuccess,
  });
}

export function useRemoveRate() {
  const onSuccess = useRefresh();
  return useMutation({
    mutationFn: (currency: string) => api<void>(`/money/rates/${currency}`, { method: "DELETE" }),
    onSuccess,
  });
}
