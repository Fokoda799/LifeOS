"use client";

import { addDays, bucketTasks, localDay } from "@lifeos/shared";
import { CalendarDays } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";
import { QuickAddTask } from "./quick-add-task";
import { TaskSection } from "./task-section";
import { useTaskActions } from "./use-task-actions";
import { useOpenTasks } from "./use-tasks";

export function UpcomingView() {
  const t = useTranslations("Tasks.upcoming");
  const tc = useTranslations("Common");
  const format = useFormatter();
  const actions = useTaskActions();
  const { data, isPending, isError, refetch } = useOpenTasks();

  const today = localDay(new Date());
  const tomorrow = addDays(today, 1);
  const { upcoming } = bucketTasks(data?.tasks ?? [], today);

  const label = (day: string) => {
    const text = format.dateTime(new Date(`${day}T00:00:00`), {
      weekday: "long",
      day: "numeric",
      month: "long",
    });
    return day === tomorrow ? t("tomorrow", { date: text }) : text;
  };

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button asChild variant="outline">
          <Link href="/tasks">{t("allTasks")}</Link>
        </Button>
      </div>

      <QuickAddTask dueDate={tomorrow} />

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

      {data && upcoming.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <CalendarDays aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
        </section>
      )}

      {upcoming.map((group) => (
        <TaskSection
          key={group.day}
          heading={label(group.day)}
          tasks={group.tasks}
          projects={actions.projects}
          labels={actions.labels}
          today={today}
          actions={actions}
        />
      ))}
      {actions.dialogs}
    </div>
  );
}
