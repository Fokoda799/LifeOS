"use client";

import type { Label, Project, Task } from "@lifeos/shared";
import { Check, Flag, ListTree, Pencil, Repeat, Trash2 } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
import { cn } from "@/lib/utils";
import { LabelChip } from "./label-chip";
import { priorityClasses } from "./priority";
import { ProjectDot } from "./project-dot";

export function TaskRow({
  task,
  project,
  labels = [],
  today,
  onToggle,
  onEdit,
  onDelete,
}: {
  task: Task;
  /** Shown as a small tag when the list mixes projects. */
  project?: Project;
  /** Every label of the user: the row shows the ones on this task. */
  labels?: Label[];
  today: string;
  onToggle: () => void;
  onEdit: () => void;
  onDelete: () => void;
}) {
  const t = useTranslations("Tasks");
  const format = useFormatter();
  const done = task.completedAt !== null;
  const overdue = !done && task.dueDate !== null && task.dueDate < today;
  const taskLabels = labels.filter((l) => task.labelIds.includes(l.id));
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
        {(due ||
          project ||
          task.recurrence ||
          task.notes ||
          task.priority > 0 ||
          task.subtasks.total > 0 ||
          taskLabels.length > 0) && (
          <p className="flex flex-wrap items-center gap-x-3 gap-y-1 text-sm text-muted-foreground">
            {due && (
              <span className={cn(overdue && "font-bold text-destructive")}>
                {overdue ? t("overdue", { date: due }) : t("due", { date: due })}
              </span>
            )}
            {task.recurrence && (
              <span
                className="inline-flex items-center"
                title={t("repeat.aria", { rule: t(`repeat.${task.recurrence}`) })}
              >
                <Repeat aria-hidden className="size-3.5" />
                <span className="sr-only">
                  {t("repeat.aria", { rule: t(`repeat.${task.recurrence}`) })}
                </span>
              </span>
            )}
            {project && (
              <span className="inline-flex items-center gap-1.5">
                <ProjectDot color={project.color} className="size-2.5" />
                <bdi>{project.name}</bdi>
              </span>
            )}
            {task.priority > 0 && (
              <span
                className={cn(
                  "inline-flex items-center gap-1 font-bold",
                  priorityClasses[task.priority as 1 | 2 | 3],
                )}
                title={t("priorityAria", { level: t(`priority.${task.priority}`) })}
              >
                <Flag aria-hidden className="size-3.5" />
                <span className="sr-only">
                  {t("priorityAria", { level: t(`priority.${task.priority}`) })}
                </span>
              </span>
            )}
            {task.subtasks.total > 0 && (
              <span
                className="inline-flex items-center gap-1"
                title={t("subtaskProgress", {
                  done: task.subtasks.done,
                  total: task.subtasks.total,
                })}
              >
                <ListTree aria-hidden className="size-3.5" />
                <bdi>
                  {task.subtasks.done}/{task.subtasks.total}
                </bdi>
              </span>
            )}
            {task.notes && <span className="truncate">{task.notes}</span>}
          </p>
        )}
        {taskLabels.length > 0 && (
          <p className="mt-1 flex flex-wrap gap-1.5">
            {taskLabels.map((label) => (
              <LabelChip key={label.id} label={label} />
            ))}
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
