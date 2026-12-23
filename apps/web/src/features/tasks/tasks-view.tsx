"use client";

import { MAX_TASKS_PER_USER, type Task } from "@lifeos/shared";
import { ChevronDown, ChevronRight, ListChecks, Plus } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Link } from "@/i18n/navigation";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { DeleteTaskDialog } from "./delete-task-dialog";
import { ProjectDot } from "./project-dot";
import { TaskDialog } from "./task-dialog";
import { TaskRow, todayDay } from "./task-row";
import { useCreateTask, useProjects, useTasks, useUpdateTask, type Scope } from "./use-tasks";

const chip =
  "inline-flex items-center gap-2 rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary";

export function TasksView() {
  const t = useTranslations("Tasks");
  const tc = useTranslations("Common");
  const [scope, setScope] = useState<Scope>("all");
  const [title, setTitle] = useState("");
  const [showDone, setShowDone] = useState(false);
  const [editing, setEditing] = useState<Task | null>(null);
  const [deleting, setDeleting] = useState<Task | null>(null);

  const projects = useProjects();
  const tasks = useTasks(scope);
  const create = useCreateTask();
  const update = useUpdateTask();

  const allProjects = projects.data?.projects ?? [];
  const active = allProjects.filter((p) => p.archivedAt === null);
  const byId = new Map(allProjects.map((p) => [p.id, p] as const));
  // A project that was archived or deleted since the chip was picked falls back to "all".
  const effectiveScope = scope === "all" || scope === "inbox" || byId.has(scope) ? scope : "all";

  const list = tasks.data?.tasks ?? [];
  const open = list.filter((x) => x.completedAt === null);
  const done = list.filter((x) => x.completedAt !== null);
  const today = todayDay();

  function add(event: React.FormEvent) {
    event.preventDefault();
    const clean = title.trim();
    if (!clean) return;
    create.mutate(
      {
        title: clean,
        // New tasks land in the project being viewed, otherwise in the Inbox.
        projectId: effectiveScope === "all" || effectiveScope === "inbox" ? null : effectiveScope,
      },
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

  function toggle(task: Task) {
    update.mutate(
      { id: task.id, input: { completed: task.completedAt === null } },
      { onError: () => toast.error(t("errorSave")) },
    );
  }

  const row = (task: Task) => (
    <TaskRow
      key={task.id}
      task={task}
      today={today}
      project={effectiveScope === "all" && task.projectId ? byId.get(task.projectId) : undefined}
      onToggle={() => toggle(task)}
      onEdit={() => setEditing(task)}
      onDelete={() => setDeleting(task)}
    />
  );

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <Button asChild variant="outline">
          <Link href="/tasks/projects">{t("manageProjects")}</Link>
        </Button>
      </div>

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

      <div role="group" aria-label={t("filterLabel")} className="flex flex-wrap gap-2">
        {[
          { id: "all", label: t("filterAll") },
          { id: "inbox", label: t("inbox") },
        ].map((f) => (
          <button
            key={f.id}
            type="button"
            aria-pressed={effectiveScope === f.id}
            onClick={() => setScope(f.id)}
            className={cn(
              chip,
              effectiveScope === f.id
                ? "border-primary bg-primary/10 text-primary"
                : "border-border text-muted-foreground hover:bg-muted",
            )}
          >
            {f.label}
          </button>
        ))}
        {active.map((p) => (
          <button
            key={p.id}
            type="button"
            aria-pressed={effectiveScope === p.id}
            onClick={() => setScope(p.id)}
            className={cn(
              chip,
              effectiveScope === p.id
                ? "border-primary bg-primary/10 text-primary"
                : "border-border text-muted-foreground hover:bg-muted",
            )}
          >
            <ProjectDot color={p.color} />
            <bdi>{p.name}</bdi>
            {p.openTasks > 0 && <span className="text-xs">{p.openTasks}</span>}
          </button>
        ))}
      </div>

      {tasks.isPending && <p className="text-muted-foreground">{tc("loading")}</p>}

      {tasks.isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => tasks.refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {tasks.data && list.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <ListChecks aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
        </section>
      )}

      {open.length > 0 && <ul className="grid gap-2">{open.map(row)}</ul>}
      {tasks.data && open.length === 0 && done.length > 0 && (
        <p className="text-muted-foreground">{t("allDone")}</p>
      )}

      {done.length > 0 && (
        <section className="grid gap-3">
          <button
            type="button"
            aria-expanded={showDone}
            onClick={() => setShowDone((v) => !v)}
            className="flex items-center gap-2 justify-self-start text-lg font-extrabold focus-visible:outline-2 focus-visible:outline-primary"
          >
            {showDone ? (
              <ChevronDown aria-hidden className="size-5" />
            ) : (
              <ChevronRight aria-hidden className="size-5 rtl:rotate-180" />
            )}
            {t("completed", { count: done.length })}
          </button>
          {showDone && <ul className="grid gap-2">{done.map(row)}</ul>}
        </section>
      )}

      {tasks.data?.truncated && <p className="text-sm text-muted-foreground">{t("truncated")}</p>}

      <TaskDialog
        task={editing}
        projects={allProjects}
        onOpenChange={(openState) => !openState && setEditing(null)}
      />
      <DeleteTaskDialog
        task={deleting}
        onOpenChange={(openState) => !openState && setDeleting(null)}
      />
    </div>
  );
}
