"use client";

import { FOOTBALL_LIST_LIMIT, footballWeeks, localDay, type FootballEntry } from "@lifeos/shared";
import { Goal, Pencil, Plus, Trash2 } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { FootballDialog } from "./football-dialog";
import { useDeleteFootball, useFootball } from "./use-football";

const WEEKS = 8;
const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

function Stat({ label, value }: { label: string; value: string }) {
  return (
    <div className="rounded-2xl border-2 border-border bg-card p-3 text-center">
      <p className="text-2xl font-extrabold tabular-nums">{value}</p>
      <p className="text-xs font-bold text-muted-foreground">{label}</p>
    </div>
  );
}

function DeleteDialog({
  entry,
  onOpenChange,
}: {
  entry: FootballEntry | null;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.football");
  const format = useFormatter();
  const remove = useDeleteFootball();
  return (
    <Dialog open={!!entry} onOpenChange={onOpenChange}>
      {entry && (
        <DialogContent data-tool="training" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold">
              {t("deleteTitle", {
                date: format.dateTime(new Date(`${entry.date}T00:00:00`), { dateStyle: "medium" }),
              })}
            </DialogTitle>
            <DialogDescription>{t("deleteDescription")}</DialogDescription>
          </DialogHeader>
          <DialogFooter>
            <Button variant="outline" onClick={() => onOpenChange(false)}>
              {t("cancel")}
            </Button>
            <Button
              variant="destructive"
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(entry.id, {
                  onSuccess: () => {
                    toast.success(t("toastDeleted"));
                    onOpenChange(false);
                  },
                  onError: () => toast.error(t("errorDelete")),
                })
              }
            >
              {t("delete")}
            </Button>
          </DialogFooter>
        </DialogContent>
      )}
    </Dialog>
  );
}

export function FootballView() {
  const t = useTranslations("Training.football");
  const tc = useTranslations("Common");
  const format = useFormatter();
  const { data, isPending, isError, refetch } = useFootball();
  // null = closed, {} = add, { entry } = edit
  const [dialog, setDialog] = useState<{ entry?: FootballEntry } | null>(null);
  const [deleting, setDeleting] = useState<FootballEntry | null>(null);

  const entries = data?.entries ?? [];
  const today = localDay(new Date());
  const weeks = footballWeeks(entries, today, WEEKS);
  const thisWeek = weeks[weeks.length - 1]!;
  const maxLoad = Math.max(1, ...weeks.map((w) => w.load));
  const dayLabel = (d: string) =>
    format.dateTime(new Date(`${d}T00:00:00`), { day: "numeric", month: "short" });

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button onClick={() => setDialog({})}>
          <Plus aria-hidden />
          {t("add")}
        </Button>
      </div>

      {isPending && <p className="text-muted-foreground">{tc("loading")}</p>}
      {isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {data && entries.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Goal aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {entries.length > 0 && (
        <>
          <section aria-labelledby="fb-week" className="grid gap-3">
            <h2 id="fb-week" className="text-lg font-extrabold">
              {t("thisWeek")}
            </h2>
            <div className="grid grid-cols-2 gap-2 sm:grid-cols-4">
              <Stat label={t("statSessions")} value={String(thisWeek.sessions)} />
              <Stat label={t("statMinutes")} value={String(thisWeek.minutes)} />
              <Stat label={t("statLoad")} value={String(thisWeek.load)} />
              <Stat label={t("statDistance")} value={`${thisWeek.distanceKm} km`} />
            </div>
          </section>

          <section aria-labelledby="fb-trend" className="grid gap-3">
            <h2 id="fb-trend" className="text-lg font-extrabold">
              {t("trend", { weeks: WEEKS })}
            </h2>
            <p className="text-sm text-muted-foreground">{t("trendHint")}</p>
            <ol className="flex h-40 items-end gap-2 rounded-2xl border-2 border-border bg-card p-3">
              {weeks.map((w) => (
                <li
                  key={w.weekStart}
                  className="flex h-full min-w-0 flex-1 flex-col items-center justify-end gap-1"
                  title={t("weekTitle", {
                    date: dayLabel(w.weekStart),
                    load: w.load,
                    minutes: w.minutes,
                  })}
                >
                  <span className="sr-only">
                    {t("weekTitle", {
                      date: dayLabel(w.weekStart),
                      load: w.load,
                      minutes: w.minutes,
                    })}
                  </span>
                  <div
                    aria-hidden
                    className="w-full max-w-10 rounded-t-lg bg-primary"
                    style={{ height: `${Math.max(w.load > 0 ? 4 : 0, (w.load / maxLoad) * 100)}%` }}
                  />
                  <span aria-hidden className="text-[10px] font-bold text-muted-foreground">
                    {dayLabel(w.weekStart)}
                  </span>
                </li>
              ))}
            </ol>
          </section>

          <section aria-labelledby="fb-list" className="grid gap-3">
            <h2 id="fb-list" className="text-lg font-extrabold">
              {t("history")}
            </h2>
            <ul className="grid gap-2">
              {entries.map((e) => (
                <li
                  key={e.id}
                  className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-3"
                >
                  <div className="min-w-0 flex-1">
                    <p className="font-bold">
                      {t(`kinds.${e.kind}`)} ·{" "}
                      {format.dateTime(new Date(`${e.date}T00:00:00`), { dateStyle: "medium" })}
                    </p>
                    <p className="text-sm text-muted-foreground">
                      {t("minutesValue", { count: e.durationMinutes })} ·{" "}
                      {t("intensityValue", { n: e.intensity })}
                      {e.distanceKm !== null && <> · {e.distanceKm} km</>} ·{" "}
                      {t("loadValue", { load: e.load })}
                    </p>
                    {e.notes && (
                      <p dir="auto" className="mt-0.5 truncate text-sm text-muted-foreground">
                        {e.notes}
                      </p>
                    )}
                  </div>
                  <button
                    type="button"
                    className={iconButton}
                    onClick={() => setDialog({ entry: e })}
                    aria-label={t("editAria", { date: dayLabel(e.date) })}
                  >
                    <Pencil aria-hidden className="size-4" />
                  </button>
                  <button
                    type="button"
                    className={iconButton}
                    onClick={() => setDeleting(e)}
                    aria-label={t("deleteAria", { date: dayLabel(e.date) })}
                  >
                    <Trash2 aria-hidden className="size-4" />
                  </button>
                </li>
              ))}
            </ul>
            {data?.truncated && (
              <p className="text-sm text-muted-foreground">
                {t("truncated", { max: FOOTBALL_LIST_LIMIT })}
              </p>
            )}
          </section>
        </>
      )}

      <FootballDialog
        open={dialog !== null}
        entry={dialog?.entry}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteDialog entry={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
