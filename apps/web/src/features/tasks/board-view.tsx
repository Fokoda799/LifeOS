"use client";

import { useTranslations } from "next-intl";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { cn } from "@/lib/utils";
import { KanbanBoard } from "./kanban-board";
import { ProjectDot } from "./project-dot";
import { QuickAddTask } from "./quick-add-task";
import { useTaskActions } from "./use-task-actions";
import { useProjects, useTasks, type Scope } from "./use-tasks";

const chip =
  "inline-flex items-center gap-2 rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary";

export function BoardView() {
  const t = useTranslations("Tasks");
  const tc = useTranslations("Common");
  const [scope, setScope] = useState<Scope>("all");
  const projects = useProjects();
  const actions = useTaskActions();
  const allProjects = projects.data?.projects ?? [];
  const active = allProjects.filter((p) => p.archivedAt === null);
  const known = new Set(allProjects.map((p) => p.id));
  // A project archived or deleted since the chip was picked falls back to "all".
  const effective = scope === "all" || scope === "inbox" || known.has(scope) ? scope : "all";
  const tasks = useTasks(effective);

  return (
    <div className="mx-auto grid max-w-6xl gap-6">
      <p className="max-w-xl text-muted-foreground">{t("board.description")}</p>

      <QuickAddTask projectId={effective === "all" || effective === "inbox" ? null : effective} />

      <div role="group" aria-label={t("filterLabel")} className="flex flex-wrap gap-2">
        {[
          { id: "all", label: t("filterAll") },
          { id: "inbox", label: t("inbox") },
        ].map((f) => (
          <button
            key={f.id}
            type="button"
            aria-pressed={effective === f.id}
            onClick={() => setScope(f.id)}
            className={cn(
              chip,
              effective === f.id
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
            aria-pressed={effective === p.id}
            onClick={() => setScope(p.id)}
            className={cn(
              chip,
              effective === p.id
                ? "border-primary bg-primary/10 text-primary"
                : "border-border text-muted-foreground hover:bg-muted",
            )}
          >
            <ProjectDot color={p.color} />
            <bdi>{p.name}</bdi>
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

      {tasks.data && (
        <KanbanBoard
          tasks={tasks.data.tasks}
          projects={allProjects}
          labels={actions.labels}
          showProject={effective === "all"}
          onEdit={actions.edit}
        />
      )}
      {tasks.data?.truncated && <p className="text-sm text-muted-foreground">{t("truncated")}</p>}

      {actions.dialogs}
    </div>
  );
}
