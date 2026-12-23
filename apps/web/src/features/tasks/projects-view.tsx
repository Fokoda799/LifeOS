"use client";

import type { Project } from "@lifeos/shared";
import { Archive, ArchiveRestore, FolderKanban, Pencil, Plus, Trash2 } from "lucide-react";
import { useTranslations } from "next-intl";
import { useState } from "react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";
import { DeleteProjectDialog } from "./delete-project-dialog";
import { ProjectDialog } from "./project-dialog";
import { projectColorClasses } from "./colors";
import { cn } from "@/lib/utils";
import { useProjects, useUpdateProject } from "./use-tasks";

const iconButton =
  "grid size-9 shrink-0 place-items-center rounded-lg text-muted-foreground hover:bg-muted hover:text-foreground focus-visible:outline-2 focus-visible:outline-primary";

export function ProjectsView() {
  const t = useTranslations("Tasks.projects");
  const tc = useTranslations("Common");
  const { data, isPending, isError, refetch } = useProjects();
  const update = useUpdateProject();

  // null = closed, {} = add, { project } = edit
  const [dialog, setDialog] = useState<{ project?: Project } | null>(null);
  const [deleting, setDeleting] = useState<Project | null>(null);

  const projects = data?.projects ?? [];
  const active = projects.filter((p) => p.archivedAt === null);
  const archived = projects.filter((p) => p.archivedAt !== null);

  function toggleArchive(project: Project) {
    const archiving = project.archivedAt === null;
    update.mutate(
      { id: project.id, input: { archived: archiving } },
      {
        onSuccess: () => toast.success(t(archiving ? "toastArchived" : "toastRestored")),
        onError: () => toast.error(t("errorSave")),
      },
    );
  }

  const card = (project: Project) => (
    <li
      key={project.id}
      className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-4"
    >
      <span
        className={cn(
          "grid size-11 shrink-0 place-items-center rounded-2xl",
          projectColorClasses[project.color].tint,
        )}
      >
        <FolderKanban aria-hidden className="size-5" />
      </span>
      <div className="min-w-0 flex-1">
        <p dir="auto" className="truncate font-bold">
          {project.name}
        </p>
        <p className="text-sm text-muted-foreground">
          {t("openCount", { count: project.openTasks })}
        </p>
      </div>
      <button
        type="button"
        className={iconButton}
        aria-label={t("editAria", { name: project.name })}
        onClick={() => setDialog({ project })}
      >
        <Pencil aria-hidden className="size-4" />
      </button>
      <button
        type="button"
        className={iconButton}
        aria-label={t(project.archivedAt ? "restoreAria" : "archiveAria", { name: project.name })}
        onClick={() => toggleArchive(project)}
      >
        {project.archivedAt ? (
          <ArchiveRestore aria-hidden className="size-4" />
        ) : (
          <Archive aria-hidden className="size-4" />
        )}
      </button>
      <button
        type="button"
        className={cn(iconButton, "hover:text-destructive")}
        aria-label={t("deleteAria", { name: project.name })}
        onClick={() => setDeleting(project)}
      >
        <Trash2 aria-hidden className="size-4" />
      </button>
    </li>
  );

  return (
    <div className="mx-auto grid max-w-3xl gap-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <p className="max-w-xl text-muted-foreground">{t("description")}</p>
        <div className="flex gap-2">
          <Button asChild variant="outline">
            <Link href="/tasks">{t("backToTasks")}</Link>
          </Button>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </div>
      </div>

      {isPending && <p className="text-muted-foreground">{tc("loading")}</p>}

      {isError && (
        <div className="flex flex-wrap items-center gap-3">
          <p role="alert" className="text-destructive">
            {t("errorLoad")}
          </p>
          <Button variant="outline" size="sm" onClick={() => refetch()}>
            {tc("retry")}
          </Button>
        </div>
      )}

      {data && projects.length === 0 && (
        <section className="grid justify-items-start gap-3 rounded-3xl border-2 border-dashed border-border bg-card p-8">
          <span className="grid size-12 place-items-center rounded-2xl bg-primary/10 text-primary">
            <FolderKanban aria-hidden className="size-6" />
          </span>
          <h2 className="text-xl">{t("emptyTitle")}</h2>
          <p className="text-muted-foreground">{t("emptyDescription")}</p>
          <Button onClick={() => setDialog({})}>
            <Plus aria-hidden />
            {t("add")}
          </Button>
        </section>
      )}

      {active.length > 0 && <ul className="grid gap-3">{active.map(card)}</ul>}

      {archived.length > 0 && (
        <section className="grid gap-3">
          <h2 className="text-xl">{t("archivedTitle")}</h2>
          <ul className="grid gap-3">{archived.map(card)}</ul>
        </section>
      )}

      <ProjectDialog
        open={dialog !== null}
        project={dialog?.project}
        onOpenChange={(open) => !open && setDialog(null)}
      />
      <DeleteProjectDialog project={deleting} onOpenChange={(open) => !open && setDeleting(null)} />
    </div>
  );
}
