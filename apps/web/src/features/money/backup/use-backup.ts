"use client";

import { useMutation, useQueryClient } from "@tanstack/react-query";
import type { BackupFile, RestoreBackupInput, RestoreResult } from "@lifeos/shared";
import { api } from "@/lib/api";

/** Fetches the backup and saves it as a .json file. Resolves with the file so the page can count rows. */
export function useDownloadBackup() {
  return useMutation({
    mutationFn: async (fileName: string) => {
      const backup = await api<BackupFile>("/money/backup");
      const blob = new Blob([JSON.stringify(backup, null, 2)], { type: "application/json" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = fileName;
      document.body.append(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      return backup;
    },
  });
}

export function useRestoreBackup() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (input: RestoreBackupInput) =>
      api<RestoreResult>("/money/backup/restore", {
        method: "POST",
        body: JSON.stringify(input),
      }),
    // A restore can touch every Money list, so refresh them all.
    onSuccess: () => qc.invalidateQueries(),
  });
}
