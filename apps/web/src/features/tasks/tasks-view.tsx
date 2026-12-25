"use client";

import { localDay, type Task } from "@lifeos/shared";
import { ChevronDown, ChevronRight, ListChecks } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";
import { cn } from "@/lib/utils";
import { ProjectDot } from "./project-dot";
import { QuickAddTask } from "./quick-add-task";
import { TaskRow } from "./task-row";
import { useTaskActions } from "./use-task-actions";
import { LabelChip } from "./label-chip";
import { useLabels, useProjects, useTasks, type Scope } from "./use-tasks";

const chip =
  "inline-flex items-center gap-2 rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary";

export function TasksView() {
  const t = useTranslations("Tasks");
  const tc = useTranslations("Common");
  const [scope, setScope] = useState<Scope>("all");
  const [labelId, setLabelId] = useState<string | null>(null);
  const [showDone, setShowDone] = useState(false);

  const projects = useProjects();
  const labels = useLabels();
  const allLabels = labels.data?.labels ?? [];
  // A label deleted since it was picked stops filtering.
  const effectiveLabel = allLabels.some((l) => l.id === labelId) ? labelId : null;
  const tasks = useTasks(scope, effectiveLabel);
  const actions = useTaskActions();

  const allProjects = projects.data?.projects ?? [];
  const active = allProjects.filter((p) => p.archivedAt === null);
  const byId = new Map(allProjects.map((p) => [p.id, p] as const));
  // A project that was archived or deleted since the chip was picked falls back to "all".
  const effectiveScope = scope === "all" || scope === "inbox" || byId.has(scope) ? scope : "all";

  const list = tasks.data?.tasks ?? [];
  const open = list.filter((x) => x.completedAt === null);
  const done = list.filter((x) => x.completedAt !== null);
  const today = localDay(new Date());

  const row = (task: Task) => (
    <TaskRow
      key={task.id}
      task={task}
      today={today}
      labels={allLabels}
      project={effectiveScope === "all" && task.projectId ? byId.get(task.projectId) : undefined}
      onToggle={() => actions.toggle(task)}
      onEdit={() => actions.edit(task)}
      onDelete={() => actions.remove(task)}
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

      {/* New tasks land in the project being viewed, otherwise in the Inbox. */}
      <QuickAddTask
        projectId={effectiveScope === "all" || effectiveScope === "inbox" ? null : effectiveScope}
      />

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

      {allLabels.length > 0 && (
        <div
          role="group"
          aria-label={t("labelsFilterLabel")}
          className="flex flex-wrap items-center gap-2"
        >
          {allLabels.map((label) => (
            <button
              key={label.id}
              type="button"
              aria-pressed={effectiveLabel === label.id}
              onClick={() => setLabelId(effectiveLabel === label.id ? null : label.id)}
              className={cn(
                "rounded-full border-2 p-0.5 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                effectiveLabel === label.id
                  ? "border-primary"
                  : "border-transparent opacity-70 hover:opacity-100",
              )}
            >
              <LabelChip label={label} />
            </button>
          ))}
          <Link href="/tasks/labels" className="text-sm font-bold text-primary hover:underline">
            {t("manageLabels")}
          </Link>
        </div>
      )}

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

      {actions.dialogs}
    </div>
  );
}
