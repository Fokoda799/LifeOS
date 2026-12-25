"use client";

import type { Task } from "@lifeos/shared";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { DeleteTaskDialog } from "./delete-task-dialog";
import { TaskDialog } from "./task-dialog";
import { useLabels, useProjects, useUpdateTask } from "./use-tasks";

/** What every task list needs: tick a task, edit it, delete it. `dialogs` must be rendered once. */
export function useTaskActions() {
  const t = useTranslations("Tasks");
  const update = useUpdateTask();
  const projects = useProjects();
  const labels = useLabels();
  const [editing, setEditing] = useState<Task | null>(null);
  const [deleting, setDeleting] = useState<Task | null>(null);

  return {
    projects: projects.data?.projects ?? [],
    labels: labels.data?.labels ?? [],
    toggle: (task: Task) =>
      update.mutate(
        { id: task.id, input: { completed: task.completedAt === null } },
        { onError: () => toast.error(t("errorSave")) },
      ),
    edit: setEditing,
    remove: setDeleting,
    dialogs: (
      <>
        <TaskDialog
          task={editing}
          projects={projects.data?.projects ?? []}
          labels={labels.data?.labels ?? []}
          onOpenChange={(open) => !open && setEditing(null)}
        />
        <DeleteTaskDialog task={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
      </>
    ),
  };
}
