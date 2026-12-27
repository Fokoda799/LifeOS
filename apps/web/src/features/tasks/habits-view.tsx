"use client";

import { addDays, localDay, type Habit } from "@lifeos/shared";
import { Check, Flame, Pencil, Plus, Repeat, Trash2 } from "lucide-react";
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
import { cn } from "@/lib/utils";
import { projectColorClasses } from "./colors";
import { HabitDialog } from "./habit-dialog";
import { useDeleteHabit, useHabitCheckin, useHabits } from "./use-tasks";

const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

const WEEK = 7;

function HabitCard({
  habit,
  today,
  onEdit,
  onDelete,
}: {
  habit: Habit;
  today: string;
  onEdit: () => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Tasks.habits");
  const format = useFormatter();
  const checkin = useHabitCheckin();
  const done = new Set(habit.recentDone);
  const week = Array.from({ length: WEEK }, (_, i) => addDays(today, i - (WEEK - 1)));
  const swatch = projectColorClasses[habit.color].swatch;

  function toggle(day: string) {
    checkin.mutate(
      { id: habit.id, input: { day, done: !done.has(day) } },
      { onError: () => toast.error(t("errorCheckin")) },
    );
  }

  return (
    <li className="grid gap-4 rounded-2xl border-2 border-border bg-card p-4">
      <div className="flex items-center gap-3">
        <button
          type="button"
          role="checkbox"
          aria-checked={habit.doneToday}
          aria-label={
            habit.doneToday
              ? t("markTodayUndone", { name: habit.name })
              : t("markTodayDone", { name: habit.name })
          }
          disabled={checkin.isPending}
          onClick={() => toggle(today)}
          className={cn(
            "grid size-10 shrink-0 place-items-center rounded-full border-2 text-white transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
            habit.doneToday
              ? cn(swatch, "border-transparent")
              : "border-border text-transparent hover:border-primary",
          )}
        >
          <Check aria-hidden className="size-5" />
        </button>
        <div className="min-w-0 flex-1">
          <p dir="auto" className="break-words text-lg font-extrabold">
            {habit.name}
          </p>
          <p className="flex flex-wrap items-center gap-x-4 gap-y-1 text-sm text-muted-foreground">
            <span
              className={cn(
                "inline-flex items-center gap-1 font-bold",
                habit.streak > 0 && "text-cat-orange",
              )}
            >
              <Flame aria-hidden className="size-4" />
              {t("streak", { count: habit.streak })}
            </span>
            <span>{t("best", { count: habit.bestStreak })}</span>
            {habit.days.length < 7 && (
              <span className="inline-flex items-center gap-1">
                <Repeat aria-hidden className="size-3.5" />
                {habit.days
                  .map((d) => format.dateTime(new Date(2026, 0, 4 + d), { weekday: "short" }))
                  .join(" · ")}
              </span>
            )}
          </p>
        </div>
        <button
          type="button"
          className={iconButton}
          onClick={onEdit}
          aria-label={t("editAria", { name: habit.name })}
        >
          <Pencil aria-hidden className="size-4" />
        </button>
        <button
          type="button"
          className={cn(iconButton, "hover:text-destructive")}
          onClick={onDelete}
          aria-label={t("deleteAria", { name: habit.name })}
        >
          <Trash2 aria-hidden className="size-4" />
        </button>
      </div>

      <ol className="grid grid-cols-7 gap-1.5" aria-label={t("weekAria", { name: habit.name })}>
        {week.map((day) => {
          const weekdayNum = new Date(`${day}T00:00:00Z`).getUTCDay();
          const scheduled = habit.days.includes(weekdayNum);
          const isDone = done.has(day);
          const label = format.dateTime(new Date(`${day}T00:00:00`), { dateStyle: "medium" });
          return (
            <li key={day} className="grid justify-items-center gap-1">
              <span className="text-xs font-bold text-muted-foreground">
                {format.dateTime(new Date(`${day}T00:00:00`), { weekday: "narrow" })}
              </span>
              <button
                type="button"
                role="checkbox"
                aria-checked={isDone}
                aria-label={t("dayAria", { name: habit.name, date: label })}
                disabled={checkin.isPending}
                onClick={() => toggle(day)}
                className={cn(
                  "grid size-8 place-items-center rounded-full border-2 text-xs font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                  isDone
                    ? cn(swatch, "border-transparent text-white")
                    : scheduled
                      ? "border-border text-muted-foreground hover:border-primary"
                      : "border-dashed border-border/60 text-muted-foreground/50 hover:border-primary",
                  day === today && !isDone && "border-primary",
                )}
              >
                {isDone ? <Check aria-hidden className="size-4" /> : Number(day.slice(8))}
              </button>
            </li>
          );
        })}
      </ol>
    </li>
  );
}

function DeleteHabitDialog({
  habit,
  onOpenChange,
}: {
  habit: Habit | null;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks.habits");
  const tc = useTranslations("Tasks");
  const remove = useDeleteHabit();
  return (
    <Dialog open={!!habit} onOpenChange={onOpenChange}>
      {habit && (
        <DialogContent data-tool="tasks" className="sm:max-w-md">
          <DialogHeader>
            <DialogTitle className="text-xl font-extrabold" dir="auto">
              {t("deleteTitle", { name: habit.name })}
            </DialogTitle>
            <DialogDescription>{t("deleteDescription")}</DialogDescription>
          </DialogHeader>
          <DialogFooter>
            <Button variant="outline" onClick={() => onOpenChange(false)}>
              {tc("cancel")}
            </Button>
            <Button
              variant="destructive"
              disabled={remove.isPending}
              onClick={() =>
                remove.mutate(habit.id, {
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

export function HabitsView() {
  const t = useTranslations("Tasks.habits");
  const tc = useTranslations("Common");
  const today = localDay(new Date());
  const { data, isPending, isError, refetch } = useHabits(today);
  // null = closed, {} = add, { habit } = edit
  const [dialog, setDialog] = useState<{ habit?: Habit } | null>(null);
  const [deleting, setDeleting] = useState<Habit | null>(null);
  const habits = data?.habits ?? [];
  const doneCount = habits.filter((h) => h.doneToday).length;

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

      {data && habits.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <Flame aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {habits.length > 0 && (
        <>
          <p className="font-bold text-muted-foreground">
            {t("progressToday", { done: doneCount, total: habits.length })}
          </p>
          <ul className="grid gap-3">
            {habits.map((habit) => (
              <HabitCard
                key={habit.id}
                habit={habit}
                today={today}
                onEdit={() => setDialog({ habit })}
                onDelete={() => setDeleting(habit)}
              />
            ))}
          </ul>
        </>
      )}

      <HabitDialog
        open={dialog !== null}
        habit={dialog?.habit}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteHabitDialog habit={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
