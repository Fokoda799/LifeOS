"use client";

import { useMutation, useQueryClient } from "@tanstack/react-query";
import type { AccountExport, DeleteAccountInput } from "@lifeos/shared";
import { meKey } from "@/features/auth/use-auth";
import { api } from "@/lib/api";

/** Fetches everything stored about the user and hands it to the browser as a .json download. */
export function useDownloadMyData() {
  return useMutation({
    mutationFn: async () => {
      const data = await api<AccountExport>("/users/me/export");
      const blob = new Blob([JSON.stringify(data, null, 2)], { type: "application/json" });
      const url = URL.createObjectURL(blob);
      const link = document.createElement("a");
      link.href = url;
      link.download = `lifeos-data-${data.exportedAt.slice(0, 10)}.json`;
      link.click();
      URL.revokeObjectURL(url);
    },
  });
}

export function useDeleteAccount() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: DeleteAccountInput) =>
      api<void>("/users/me", { method: "DELETE", body: JSON.stringify(input) }),
    onSuccess: () => {
      // The server already cleared the cookies. Drop cached data, then let the gate send us to /login.
      qc.removeQueries({ predicate: (q) => q.queryKey[0] !== meKey[0] });
      return qc.resetQueries({ queryKey: meKey });
    },
  });
}
