"use client";

import { MAX_SUBTASKS_PER_TASK, type Task } from "@lifeos/shared";
import { Check, Trash2 } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { useCreateTask, useDeleteTask, useSubtasks, useUpdateTask } from "./use-tasks";

/** The checklist inside a task's edit dialog. Changes save right away, no Save button needed. */
export function SubtasksList({ parent }: { parent: Task }) {
  const t = useTranslations("Tasks");
  const { data, isPending } = useSubtasks(parent.id);
  const create = useCreateTask();
  const update = useUpdateTask();
  const remove = useDeleteTask();
  const [title, setTitle] = useState("");
  const subtasks = data?.tasks ?? [];

  function add() {
    const clean = title.trim();
    if (!clean) return;
    create.mutate(
      { title: clean, parentId: parent.id },
      {
        onSuccess: () => setTitle(""),
        onError: (error) =>
          toast.error(
            error instanceof ApiRequestError && error.status === 409
              ? t("errorSubtaskLimit", { max: MAX_SUBTASKS_PER_TASK })
              : t("errorSave"),
          ),
      },
    );
  }

  return (
    <div className="grid gap-2">
      <p className="text-sm font-bold">{t("subtasksLabel")}</p>
      {isPending && <p className="text-sm text-muted-foreground">…</p>}
      {subtasks.length > 0 && (
        <ul className="grid gap-1">
          {subtasks.map((sub) => {
            const done = sub.completedAt !== null;
            return (
              <li key={sub.id} className="flex items-center gap-2">
                <button
                  type="button"
                  role="checkbox"
                  aria-checked={done}
                  aria-label={
                    done ? t("markOpen", { title: sub.title }) : t("markDone", { title: sub.title })
                  }
                  onClick={() =>
                    update.mutate(
                      { id: sub.id, input: { completed: !done } },
                      { onError: () => toast.error(t("errorSave")) },
                    )
                  }
                  className={cn(
                    "grid size-6 shrink-0 place-items-center rounded-full border-2 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                    done
                      ? "border-primary bg-primary text-primary-foreground"
                      : "border-border text-transparent hover:border-primary",
                  )}
                >
                  <Check aria-hidden className="size-3.5" />
                </button>
                <span
                  dir="auto"
                  className={cn(
                    "min-w-0 flex-1 break-words",
                    done && "text-muted-foreground line-through",
                  )}
                >
                  {sub.title}
                </span>
                <button
                  type="button"
                  aria-label={t("subtaskDelete", { title: sub.title })}
                  onClick={() =>
                    remove.mutate(sub.id, { onError: () => toast.error(t("errorDelete")) })
                  }
                  className="grid size-8 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-destructive focus-visible:outline-2 focus-visible:outline-primary"
                >
                  <Trash2 aria-hidden className="size-4" />
                </button>
              </li>
            );
          })}
        </ul>
      )}
      <div className="flex gap-2">
        <Input
          dir="auto"
          autoComplete="off"
          maxLength={200}
          aria-label={t("subtaskPlaceholder")}
          placeholder={t("subtaskPlaceholder")}
          value={title}
          onChange={(e) => setTitle(e.target.value)}
          onKeyDown={(e) => {
            // Enter adds the subtask instead of submitting the whole dialog.
            if (e.key === "Enter") {
              e.preventDefault();
              add();
            }
          }}
        />
        <Button
          type="button"
          variant="outline"
          disabled={create.isPending || title.trim().length === 0}
          onClick={add}
        >
          {t("add")}
        </Button>
      </div>
    </div>
  );
}
