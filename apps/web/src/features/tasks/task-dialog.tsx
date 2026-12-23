"use client";

import { MAX_TASKS_PER_USER, type Project, type Task } from "@lifeos/shared";
import { useTranslations } from "next-intl";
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
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { OptionSelect } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";
import { ApiRequestError } from "@/lib/api";
import { useUpdateTask } from "./use-tasks";

const INBOX = "inbox";

/** Edits an existing task. New tasks come from the quick-add field. */
export function TaskDialog({
  task,
  projects,
  onOpenChange,
}: {
  task: Task | null;
  projects: Project[];
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks");
  return (
    <Dialog open={!!task} onOpenChange={onOpenChange}>
      {/* Dialogs render in a portal, so data-tool has to be repeated here. */}
      <DialogContent data-tool="tasks" className="max-h-[90dvh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">{t("editTitle")}</DialogTitle>
          <DialogDescription>{t("editDescription")}</DialogDescription>
        </DialogHeader>
        {task && <TaskForm task={task} projects={projects} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function TaskForm({
  task,
  projects,
  onDone,
}: {
  task: Task;
  projects: Project[];
  onDone: () => void;
}) {
  const t = useTranslations("Tasks");
  const tv = useTranslations("Validation");
  const update = useUpdateTask();

  const [title, setTitle] = useState(task.title);
  const [notes, setNotes] = useState(task.notes ?? "");
  const [projectId, setProjectId] = useState(task.projectId ?? INBOX);
  const [dueDate, setDueDate] = useState(task.dueDate ?? "");
  const [missingTitle, setMissingTitle] = useState(false);

  // Archived projects stay selectable only for a task already in one.
  const choices = projects.filter((p) => p.archivedAt === null || p.id === task.projectId);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    if (title.trim().length === 0) {
      setMissingTitle(true);
      return;
    }
    update.mutate(
      {
        id: task.id,
        input: {
          title: title.trim(),
          notes: notes.trim() || null,
          projectId: projectId === INBOX ? null : projectId,
          dueDate: dueDate || null,
        },
      },
      {
        onSuccess: () => {
          toast.success(t("toastSaved"));
          onDone();
        },
        onError: (error) =>
          toast.error(
            error instanceof ApiRequestError && error.status === 409
              ? t("errorLimit", { max: MAX_TASKS_PER_USER })
              : t("errorSave"),
          ),
      },
    );
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="task-title">{t("titleLabel")}</Label>
        <Input
          id="task-title"
          dir="auto"
          autoFocus
          autoComplete="off"
          maxLength={200}
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          aria-invalid={missingTitle}
        />
        {missingTitle && (
          <p role="alert" className="text-sm text-destructive">
            {tv("required")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="task-notes">{t("notesLabel")}</Label>
        <Textarea
          id="task-notes"
          dir="auto"
          rows={4}
          maxLength={2000}
          placeholder={t("notesPlaceholder")}
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="task-project">{t("projectLabel")}</Label>
        <OptionSelect
          id="task-project"
          value={projectId}
          onValueChange={setProjectId}
          options={[
            { value: INBOX, label: t("inbox") },
            ...choices.map((p) => ({ value: p.id, label: p.name })),
          ]}
        />
      </div>

      <div className="grid gap-2">
        <Label htmlFor="task-due">{t("dueLabel")}</Label>
        <div className="flex gap-2">
          <Input
            id="task-due"
            type="date"
            dir="ltr"
            value={dueDate}
            onChange={(e) => setDueDate(e.target.value)}
          />
          {dueDate && (
            <Button type="button" variant="outline" onClick={() => setDueDate("")}>
              {t("clearDue")}
            </Button>
          )}
        </div>
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={update.isPending}>
          {update.isPending ? t("saving") : t("save")}
        </Button>
      </DialogFooter>
    </form>
  );
}
