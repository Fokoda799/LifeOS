"use client";

import { bucketTasks, localDay, type Task } from "@lifeos/shared";
import { useTranslations } from "next-intl";
import { Link } from "@/i18n/navigation";
import { useOpenTasks } from "./use-tasks";

/** Open tasks due today or overdue, for the bell. Nothing is fetched until the Tasks tool is added. */
export function useDueTasks(enabled: boolean): Task[] {
  const { data } = useOpenTasks(enabled);
  if (!enabled || !data) return [];
  const { overdue, today } = bucketTasks(data.tasks, localDay(new Date()));
  return [...overdue, ...today];
}

export function DueTasksList({ tasks, onNavigate }: { tasks: Task[]; onNavigate: () => void }) {
  const t = useTranslations("Tasks.notifications");
  const today = localDay(new Date());
  return (
    <div className="grid gap-3">
      <h3 className="text-sm font-extrabold text-muted-foreground">
        {t("heading", { count: tasks.length })}
      </h3>
      <ul className="grid max-h-72 gap-2 overflow-y-auto">
        {tasks.slice(0, 20).map((task) => (
          <li key={task.id} className="rounded-xl border-2 border-border p-3">
            <p dir="auto" className="break-words font-bold">
              {task.title}
            </p>
            {task.dueDate !== null && task.dueDate < today && (
              <p className="text-sm font-bold text-destructive">{t("overdue")}</p>
            )}
          </li>
        ))}
      </ul>
      {tasks.length > 20 && <p className="text-sm text-muted-foreground">{t("more")}</p>}
      <Link
        href="/tasks/today"
        onClick={onNavigate}
        className="font-bold text-primary hover:underline"
      >
        {t("open")}
      </Link>
    </div>
  );
}
