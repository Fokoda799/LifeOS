"use client";

import { bucketTasks, localDay } from "@lifeos/shared";
import { CalendarCheck } from "lucide-react";
import { useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";
import { QuickAddTask } from "./quick-add-task";
import { ReminderSettings } from "./reminder-settings";
import { TaskSection } from "./task-section";
import { useTaskActions } from "./use-task-actions";
import { useOpenTasks } from "./use-tasks";

export function TodayView() {
  const t = useTranslations("Tasks.today");
  const tc = useTranslations("Common");
  const actions = useTaskActions();
  const { data, isPending, isError, refetch } = useOpenTasks();

  const today = localDay(new Date());
  const { overdue, today: dueToday } = bucketTasks(data?.tasks ?? [], today);
  const empty = data && overdue.length === 0 && dueToday.length === 0;

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button asChild variant="outline">
          <Link href="/tasks">{t("allTasks")}</Link>
        </Button>
      </div>

      <QuickAddTask dueDate={today} />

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

      {empty && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <CalendarCheck aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
        </section>
      )}

      <TaskSection
        heading={t("overdueTitle")}
        tone="danger"
        tasks={overdue}
        projects={actions.projects}
        labels={actions.labels}
        today={today}
        actions={actions}
      />
      <TaskSection
        heading={t("todayTitle")}
        tasks={dueToday}
        projects={actions.projects}
        labels={actions.labels}
        today={today}
        actions={actions}
      />
      <ReminderSettings />

      {actions.dialogs}
    </div>
  );
}
