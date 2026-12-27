"use client";

import {
  MAX_LABELS_PER_TASK,
  MAX_TASKS_PER_USER,
  TASK_PRIORITIES,
  TASK_RECURRENCES,
  type Label as TaskLabel,
  type Project,
  type Task,
  type TaskPriority,
  type TaskRecurrence,
} from "@lifeos/shared";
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
import { cn } from "@/lib/utils";
import { LabelChip } from "./label-chip";
import { SubtasksList } from "./subtasks-list";
import { useUpdateTask } from "./use-tasks";

const INBOX = "inbox";

/** Edits an existing task. New tasks come from the quick-add field. */
export function TaskDialog({
  task,
  projects,
  labels,
  onOpenChange,
}: {
  task: Task | null;
  projects: Project[];
  labels: TaskLabel[];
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
        {task && (
          <TaskForm
            task={task}
            projects={projects}
            labels={labels}
            onDone={() => onOpenChange(false)}
          />
        )}
      </DialogContent>
    </Dialog>
  );
}

function TaskForm({
  task,
  projects,
  labels,
  onDone,
}: {
  task: Task;
  projects: Project[];
  labels: TaskLabel[];
  onDone: () => void;
}) {
  const t = useTranslations("Tasks");
  const tv = useTranslations("Validation");
  const update = useUpdateTask();

  const [title, setTitle] = useState(task.title);
  const [notes, setNotes] = useState(task.notes ?? "");
  const [projectId, setProjectId] = useState(task.projectId ?? INBOX);
  const [dueDate, setDueDate] = useState(task.dueDate ?? "");
  const [recurrence, setRecurrence] = useState<TaskRecurrence | "none">(task.recurrence ?? "none");
  const [priority, setPriority] = useState<TaskPriority>(task.priority);
  const [labelIds, setLabelIds] = useState<string[]>(task.labelIds);
  const [missingTitle, setMissingTitle] = useState(false);
  const isSubtask = task.parentId !== null;

  function toggleLabel(id: string) {
    setLabelIds((current) =>
      current.includes(id)
        ? current.filter((x) => x !== id)
        : current.length < MAX_LABELS_PER_TASK
          ? [...current, id]
          : current,
    );
  }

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
          // A subtask only has a title and notes: the rest belongs to its parent.
          ...(!isSubtask && {
            projectId: projectId === INBOX ? null : projectId,
            dueDate: dueDate || null,
            // Repeating counts from the due day, so no due day means no repeat.
            recurrence: dueDate && recurrence !== "none" ? recurrence : null,
            priority,
            labelIds,
          }),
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

      {!isSubtask && (
        <>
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

          <div className="grid gap-2">
            <Label htmlFor="task-repeat">{t("repeat.label")}</Label>
            <OptionSelect
              id="task-repeat"
              value={dueDate ? recurrence : "none"}
              onValueChange={(v) => setRecurrence(v as TaskRecurrence | "none")}
              disabled={!dueDate}
              options={[
                { value: "none", label: t("repeat.none") },
                ...TASK_RECURRENCES.map((r) => ({ value: r, label: t(`repeat.${r}`) })),
              ]}
            />
            {!dueDate && <p className="text-sm text-muted-foreground">{t("repeat.needsDue")}</p>}
          </div>

          <fieldset className="grid gap-2">
            <legend className="mb-1 text-sm font-bold">{t("priorityLabel")}</legend>
            <div role="radiogroup" className="flex flex-wrap gap-2">
              {TASK_PRIORITIES.map((value) => (
                <button
                  key={value}
                  type="button"
                  role="radio"
                  aria-checked={priority === value}
                  onClick={() => setPriority(value)}
                  className={cn(
                    "rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                    priority === value
                      ? "border-primary bg-primary/10 text-primary"
                      : "border-border text-muted-foreground hover:bg-muted",
                  )}
                >
                  {t(`priority.${value}`)}
                </button>
              ))}
            </div>
          </fieldset>

          <fieldset className="grid gap-2">
            <legend className="mb-1 text-sm font-bold">{t("labelsLabel")}</legend>
            {labels.length === 0 ? (
              <p className="text-sm text-muted-foreground">{t("noLabels")}</p>
            ) : (
              <div className="flex flex-wrap gap-2">
                {labels.map((label) => {
                  const on = labelIds.includes(label.id);
                  return (
                    <button
                      key={label.id}
                      type="button"
                      aria-pressed={on}
                      onClick={() => toggleLabel(label.id)}
                      className={cn(
                        "rounded-full border-2 p-0.5 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                        on ? "border-primary" : "border-transparent opacity-60 hover:opacity-100",
                      )}
                    >
                      <LabelChip label={label} className="max-w-none px-3 py-1 text-sm" />
                    </button>
                  );
                })}
              </div>
            )}
          </fieldset>

          <SubtasksList parent={task} />
        </>
      )}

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
