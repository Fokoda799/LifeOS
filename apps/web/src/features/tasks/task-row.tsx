"use client";

import type { Project, Task } from "@lifeos/shared";
import { Check, Pencil, Trash2 } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { cn } from "@/lib/utils";
import { ProjectDot } from "./project-dot";

/** Today as YYYY-MM-DD in the user's own time zone, to compare with due dates. */
export function todayDay(now = new Date()) {
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");
  return `${now.getFullYear()}-${month}-${day}`;
}

export function TaskRow({
  task,
  project,
  today,
  onToggle,
  onEdit,
  onDelete,
}: {
  task: Task;
  /** Shown as a small tag when the list mixes projects. */
  project?: Project;
  today: string;
  onToggle: () => void;
  onEdit: () => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Tasks");
  const format = useFormatter();
  const done = task.completedAt !== null;
  const overdue = !done && task.dueDate !== null && task.dueDate < today;
  const due = task.dueDate
    ? format.dateTime(new Date(`${task.dueDate}T00:00:00`), { dateStyle: "medium" })
    : null;

  return (
    <li className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-3">
      <button
        type="button"
        role="checkbox"
        aria-checked={done}
        aria-label={
          done ? t("markOpen", { title: task.title }) : t("markDone", { title: task.title })
        }
        onClick={onToggle}
        className={cn(
          "grid size-7 shrink-0 place-items-center rounded-full border-2 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
          done
            ? "border-primary bg-primary text-primary-foreground"
            : "border-border text-transparent hover:border-primary hover:text-primary/40",
        )}
      >
        <Check aria-hidden className="size-4" />
      </button>

      <div className="min-w-0 flex-1">
        <p
          dir="auto"
          className={cn("break-words font-bold", done && "text-muted-foreground line-through")}
        >
          {task.title}
        </p>
        {(due || project || task.notes) && (
          <p className="flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-muted-foreground">
            {due && (
              <span className={cn(overdue && "font-bold text-destructive")}>
                {overdue ? t("overdue", { date: due }) : t("due", { date: due })}
              </span>
            )}
            {project && (
              <span className="inline-flex items-center gap-1.5">
                <ProjectDot color={project.color} className="size-2.5" />
                <bdi>{project.name}</bdi>
              </span>
            )}
            {task.notes && <span className="truncate">{task.notes}</span>}
          </p>
        )}
      </div>

      <button
        type="button"
        onClick={onEdit}
        aria-label={t("editAria", { title: task.title })}
        className="grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary"
      >
        <Pencil aria-hidden className="size-4" />
      </button>
      <button
        type="button"
        onClick={onDelete}
        aria-label={t("deleteAria", { title: task.title })}
        className="grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-destructive focus-visible:outline-2 focus-visible:outline-primary"
      >
        <Trash2 aria-hidden className="size-4" />
      </button>
    </li>
  );
}
