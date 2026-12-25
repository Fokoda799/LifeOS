"use client";

import type { Label, Project, Task } from "@lifeos/shared";
import { cn } from "@/lib/utils";
import { TaskRow } from "./task-row";
import type { useTaskActions } from "./use-task-actions";

/** A headed list of tasks. Renders nothing when it is empty. */
export function TaskSection({
  heading,
  tone,
  tasks,
  projects,
  labels,
  today,
  actions,
}: {
  heading: string;
  tone?: "danger";
  tasks: Task[];
  projects: Project[];
  labels: Label[];
  today: string;
  actions: ReturnType<typeof useTaskActions>;
}) {
  if (tasks.length === 0) return null;
  const byId = new Map(projects.map((p) => [p.id, p] as const));
  return (
    <section className="grid gap-3">
      <h2 className={cn("text-xl", tone === "danger" && "text-destructive")}>
        {heading} <span className="text-base font-bold text-muted-foreground">{tasks.length}</span>
      </h2>
      <ul className="grid gap-2">
        {tasks.map((task) => (
          <TaskRow
            key={task.id}
            task={task}
            today={today}
            labels={labels}
            project={task.projectId ? byId.get(task.projectId) : undefined}
            onToggle={() => actions.toggle(task)}
            onEdit={() => actions.edit(task)}
            onDelete={() => actions.remove(task)}
          />
        ))}
      </ul>
    </section>
  );
}
