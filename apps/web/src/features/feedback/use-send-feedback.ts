"use client";

import { useMutation } from "@tanstack/react-query";
import type { CreateFeedbackInput, FeedbackReceived } from "@lifeos/shared";
import { api } from "@/lib/api";

export function useSendFeedback() {
  return useMutation({
    mutationFn: (input: CreateFeedbackInput) =>
      api<FeedbackReceived>("/feedback", { method: "POST", body: JSON.stringify(input) }),
  });
}
