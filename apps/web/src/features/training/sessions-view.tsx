"use client";

import { SESSIONS_LIST_LIMIT, type SessionSummary } from "@lifeos/shared";
import { Activity, ChevronRight, Play } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { OptionSelect } from "@/components/ui/select";
import { Link, useRouter } from "@/i18n/navigation";
import { ApiRequestError } from "@/lib/api";
import { useTemplates } from "./use-templates";
import { useActiveSession, useSessions, useStartSession } from "./use-sessions";

const EMPTY = "__empty__";

function duration(start: string, end: string | null) {
  if (!end) return null;
  const minutes = Math.max(
    1,
    Math.round((new Date(end).getTime() - new Date(start).getTime()) / 60000),
  );
  return minutes;
}

export function SessionsView() {
  const t = useTranslations("Training.sessions");
  const tc = useTranslations("Common");
  const format = useFormatter();
  const router = useRouter();
  const sessions = useSessions();
  const active = useActiveSession();
  const templates = useTemplates();
  const start = useStartSession();
  const [choice, setChoice] = useState(EMPTY);

  const list = sessions.data?.sessions ?? [];
  const inProgress = active.data?.session ?? null;
  const options = [
    { value: EMPTY, label: t("emptyWorkout") },
    ...(templates.data?.templates ?? []).map((tpl) => ({ value: tpl.id, label: tpl.name })),
  ];
  const selected = options.some((o) => o.value === choice) ? choice : EMPTY;

  function begin() {
    start.mutate(selected === EMPTY ? { name: t("defaultName") } : { templateId: selected }, {
      onSuccess: (session) => router.push(`/training/sessions/${session.id}`),
      onError: (error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorActive")
            : t("errorStart"),
        ),
    });
  }

  const row = (s: SessionSummary) => {
    const minutes = duration(s.startedAt, s.endedAt);
    return (
      <li key={s.id}>
        <Link
          href={`/training/sessions/${s.id}`}
          className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-4 transition-colors hover:bg-muted focus-visible:outline-2 focus-visible:outline-primary"
        >
          <div className="min-w-0 flex-1">
            <p dir="auto" className="break-words font-extrabold">
              {s.name}
            </p>
            <p className="text-sm text-muted-foreground">
              {format.dateTime(new Date(s.startedAt), { dateStyle: "medium", timeStyle: "short" })}
            </p>
            <p className="text-sm text-muted-foreground">
              {t("exerciseCount", { count: s.exerciseCount })} ·{" "}
              {t("doneSets", { count: s.doneSets })}
              {s.volumeKg > 0 && <> · {t("volume", { kg: Math.round(s.volumeKg) })}</>}
              {minutes !== null && <> · {t("minutes", { count: minutes })}</>}
            </p>
          </div>
          {s.endedAt === null && (
            <span className="rounded-full bg-primary/10 px-3 py-1 text-xs font-extrabold text-primary">
              {t("inProgress")}
            </span>
          )}
          <ChevronRight aria-hidden className="size-5 text-muted-foreground rtl:rotate-180" />
        </Link>
      </li>
    );
  };

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("description")}</p>

      {inProgress ? (
        <section className="flex flex-wrap items-center justify-between gap-3 rounded-2xl border-2 border-primary bg-primary/10 p-4">
          <div className="min-w-0">
            <p className="text-sm font-extrabold text-primary">{t("inProgress")}</p>
            <p dir="auto" className="break-words text-lg font-extrabold">
              {inProgress.name}
            </p>
          </div>
          <Button asChild>
            <Link href={`/training/sessions/${inProgress.id}`}>
              <Play aria-hidden />
              {t("resume")}
            </Link>
          </Button>
        </section>
      ) : (
        <section className="grid gap-3 rounded-2xl border-2 border-border bg-card p-4">
          <h2 className="text-lg font-extrabold">{t("startTitle")}</h2>
          <div className="flex flex-wrap items-end gap-2">
            <div className="grid min-w-48 flex-1 gap-1">
              <label htmlFor="start-choice" className="text-sm font-bold">
                {t("startFrom")}
              </label>
              <OptionSelect
                id="start-choice"
                value={selected}
                onValueChange={setChoice}
                options={options}
              />
            </div>
            <Button disabled={start.isPending || active.isPending} onClick={begin}>
              <Play aria-hidden />
              {t("start")}
            </Button>
          </div>
        </section>
      )}

      {sessions.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
      {sessions.isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => sessions.refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {sessions.data && list.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Activity aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
        </section>
      )}

      {list.length > 0 && (
        <section className="grid gap-3">
          <h2 className="text-lg font-extrabold">{t("history")}</h2>
          <ul className="grid gap-2">{list.map(row)}</ul>
          {sessions.data?.truncated && (
            <p className="text-sm text-muted-foreground">
              {t("truncated", { max: SESSIONS_LIST_LIMIT })}
            </p>
          )}
        </section>
      )}
    </div>
  );
}
