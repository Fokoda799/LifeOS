"use client";

import { MAX_TASKS_PER_USER } from "@lifeos/shared";
import { Plus } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { ApiRequestError } from "@/lib/api";
import { useCreateTask } from "./use-tasks";

/** One field, Enter to add. New tasks get the given project and due day (both optional). */
export function QuickAddTask({
  projectId,
  dueDate,
}: {
  projectId?: string | null;
  dueDate?: string;
}) {
  const t = useTranslations("Tasks");
  const create = useCreateTask();
  const [title, setTitle] = useState("");

  function add(event: React.FormEvent) {
    event.preventDefault();
    const clean = title.trim();
    if (!clean) return;
    create.mutate(
      { title: clean, projectId: projectId ?? null, dueDate },
      {
        onSuccess: () => setTitle(""),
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
    <form onSubmit={add} className="flex gap-2">
      <Input
        dir="auto"
        autoComplete="off"
        maxLength={200}
        aria-label={t("quickAddLabel")}
        placeholder={t("quickAddPlaceholder")}
        value={title}
        onChange={(e) => setTitle(e.target.value)}
      />
      <Button type="submit" disabled={create.isPending || title.trim().length === 0}>
        <Plus aria-hidden />
        {t("add")}
      </Button>
    </form>
  );
}
