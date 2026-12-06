"use client";

import {
  MAX_BACKUP_ROWS,
  backupFileSchema,
  type BackupFile,
  type RestoreMode,
  type RestoreResult,
} from "@lifeos/shared";
import { CircleCheck, Download, FileUp, TriangleAlert } from "lucide-react";
import { useTranslations } from "next-intl";
import { useRef, useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { localDay } from "@/features/money/transactions/transaction-helpers";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { useDownloadBackup, useRestoreBackup } from "./use-backup";

const MAX_FILE_BYTES = 25 * 1024 * 1024;
const SECTIONS = [
  "accounts",
  "categories",
  "transactions",
  "budgets",
  "recurring",
  "goals",
] as const;
type SectionKey = (typeof SECTIONS)[number];
const isKnown = (key: string): key is SectionKey => (SECTIONS as readonly string[]).includes(key);

type Loaded = { name: string; backup: BackupFile };
type FileError = "tooBig" | "notBackup" | "newer" | "tooManyRows" | "empty";

function Section({
  title,
  description,
  children,
}: {
  title: string;
  description?: string;
  children: React.ReactNode;
}) {
  return (
    <section className="grid gap-4 rounded-3xl border-2 border-border bg-card p-5">
      <div>
        <h2 className="text-xl">{title}</h2>
        {description && <p className="text-sm text-muted-foreground">{description}</p>}
      </div>
      {children}
    </section>
  );
}

export function BackupView() {
  const t = useTranslations("Money.backup");
  const download = useDownloadBackup();
  const restore = useRestoreBackup();
  const fileInput = useRef<HTMLInputElement>(null);

  const [loaded, setLoaded] = useState<Loaded | null>(null);
  const [fileError, setFileError] = useState<FileError | null>(null);
  const [mode, setMode] = useState<RestoreMode>("merge");
  const [confirmed, setConfirmed] = useState(false);
  const [result, setResult] = useState<RestoreResult | null>(null);

  const sectionLabel = (key: string) => (isKnown(key) ? t(`section.${key}`) : key);

  function reset() {
    setLoaded(null);
    setFileError(null);
    setMode("merge");
    setConfirmed(false);
    setResult(null);
    if (fileInput.current) fileInput.current.value = "";
  }

  async function pick(file: File | undefined) {
    setLoaded(null);
    setFileError(null);
    setConfirmed(false);
    if (!file) return;
    if (file.size > MAX_FILE_BYTES) return setFileError("tooBig");
    let parsed: ReturnType<typeof backupFileSchema.safeParse>;
    try {
      parsed = backupFileSchema.safeParse(JSON.parse(await file.text()));
    } catch {
      return setFileError("notBackup");
    }
    if (!parsed.success) return setFileError("notBackup");
    const rows = Object.values(parsed.data.data).reduce((n, r) => n + r.length, 0);
    if (rows === 0) return setFileError("empty");
    if (rows > MAX_BACKUP_ROWS) return setFileError("tooManyRows");
    setLoaded({ name: file.name, backup: parsed.data });
  }

  async function runDownload() {
    try {
      const backup = await download.mutateAsync(`lifeos-money-backup-${localDay()}.json`);
      const rows = Object.values(backup.data).reduce((n, r) => n + r.length, 0);
      toast.success(t("downloaded", { count: rows }));
    } catch {
      toast.error(t("downloadError"));
    }
  }

  async function runRestore() {
    if (!loaded) return;
    try {
      setResult(await restore.mutateAsync({ mode, backup: loaded.backup }));
    } catch (error) {
      const message =
        error instanceof ApiRequestError && typeof error.body.message === "string"
          ? error.body.message
          : null;
      toast.error(message ?? t("restoreError"));
    }
  }

  if (result) {
    const failed = Object.values(result.sections).reduce((n, s) => n + s.failed, 0);
    return (
      <div className="mx-auto grid max-w-3xl gap-6">
        <Section title={t("doneTitle")}>
          <p className="flex items-center gap-2 text-muted-foreground">
            {failed === 0 ? (
              <CircleCheck className="size-5 text-income" aria-hidden />
            ) : (
              <TriangleAlert className="size-5 text-warning" aria-hidden />
            )}
            {t(result.mode === "replace" ? "doneReplace" : "doneMerge")}
          </p>
          <ul className="grid gap-3">
            {Object.entries(result.sections).map(([key, s]) => (
              <li key={key} className="rounded-2xl border-2 border-border p-3">
                <p className="font-semibold">{sectionLabel(key)}</p>
                <p className="text-sm text-muted-foreground">
                  {t("sectionResult", { created: s.created, skipped: s.skipped, failed: s.failed })}
                </p>
                {s.problems.length > 0 && (
                  <ul className="mt-2 list-disc ps-5 text-sm text-warning">
                    {s.problems.map((p) => (
                      <li key={p}>{p}</li>
                    ))}
                  </ul>
                )}
              </li>
            ))}
          </ul>
          {result.ignored.length > 0 && (
            <p className="text-sm text-muted-foreground">
              {t("ignored", { sections: result.ignored.join(", ") })}
            </p>
          )}
          <Button className="justify-self-start" onClick={reset}>
            {t("restoreAnother")}
          </Button>
        </Section>
      </div>
    );
  }

  const canRestore = loaded !== null && (mode === "merge" || confirmed) && !restore.isPending;

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("description")}</p>

      <Section title={t("exportTitle")} description={t("exportHint")}>
        <Button className="justify-self-start" onClick={runDownload} disabled={download.isPending}>
          <Download aria-hidden />
          {download.isPending ? t("downloading") : t("download")}
        </Button>
      </Section>

      <Section title={t("restoreTitle")} description={t("restoreHint")}>
        <div className="grid gap-2">
          <input
            ref={fileInput}
            type="file"
            accept="application/json,.json"
            className="sr-only"
            id="backup-file"
            onChange={(e) => void pick(e.target.files?.[0])}
          />
          <Button
            variant="outline"
            className="justify-self-start"
            onClick={() => fileInput.current?.click()}
          >
            <FileUp aria-hidden />
            {loaded ? t("chooseAnother") : t("chooseFile")}
          </Button>
          {fileError && (
            <p role="alert" className="text-sm text-expense">
              {t(`fileError.${fileError}`, { max: MAX_BACKUP_ROWS })}
            </p>
          )}
        </div>

        {loaded && (
          <>
            <div className="rounded-2xl border-2 border-border p-3">
              <p className="font-semibold">{loaded.name}</p>
              <p className="text-sm text-muted-foreground">
                {t("madeOn", { date: loaded.backup.exportedAt.slice(0, 10) })}
              </p>
              <ul className="mt-2 flex flex-wrap gap-2">
                {Object.entries(loaded.backup.data).map(([key, rows]) => (
                  <li key={key} className="rounded-full bg-muted px-3 py-1 text-sm tabular-nums">
                    {sectionLabel(key)} · {rows.length}
                  </li>
                ))}
              </ul>
            </div>

            <fieldset className="grid gap-2">
              <legend className="mb-1 font-semibold">{t("modeTitle")}</legend>
              {(["merge", "replace"] as const).map((m) => (
                <label
                  key={m}
                  className={cn(
                    "flex cursor-pointer items-start gap-3 rounded-2xl border-2 p-3",
                    mode === m ? "border-primary" : "border-border",
                  )}
                >
                  <input
                    type="radio"
                    name="restore-mode"
                    className="mt-1"
                    checked={mode === m}
                    onChange={() => {
                      setMode(m);
                      setConfirmed(false);
                    }}
                  />
                  <span>
                    <span className="block font-semibold">{t(`mode.${m}`)}</span>
                    <span className="block text-sm text-muted-foreground">
                      {t(`modeHint.${m}`)}
                    </span>
                  </span>
                </label>
              ))}
            </fieldset>

            {mode === "replace" && (
              <label className="flex items-start gap-3 rounded-2xl border-2 border-expense p-3">
                <input
                  type="checkbox"
                  className="mt-1"
                  checked={confirmed}
                  onChange={(e) => setConfirmed(e.target.checked)}
                />
                <span className="text-sm">{t("confirmReplace")}</span>
              </label>
            )}

            <div className="flex flex-wrap gap-2">
              <Button
                variant={mode === "replace" ? "destructive" : "default"}
                onClick={runRestore}
                disabled={!canRestore}
              >
                {restore.isPending ? t("restoring") : t(mode === "replace" ? "replace" : "merge")}
              </Button>
              <Button variant="ghost" onClick={reset} disabled={restore.isPending}>
                {t("cancel")}
              </Button>
            </div>
          </>
        )}
      </Section>
    </div>
  );
}
