"use client";

import {
  CATEGORY_COLORS,
  MAX_PROJECTS_PER_USER,
  type CategoryColor,
  type Project,
} from "@lifeos/shared";
import { Check } from "lucide-react";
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
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { projectColorClasses } from "./colors";
import { useCreateProject, useUpdateProject } from "./use-tasks";

export function ProjectDialog({
  open,
  project,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  project?: Project;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks.projects");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="tasks" className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {project ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && <ProjectForm project={project} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function ProjectForm({ project, onDone }: { project?: Project; onDone: () => void }) {
  const t = useTranslations("Tasks.projects");
  const tc = useTranslations("Tasks");
  const tv = useTranslations("Validation");
  const create = useCreateProject();
  const update = useUpdateProject();
  const pending = create.isPending || update.isPending;

  const [name, setName] = useState(project?.name ?? "");
  const [color, setColor] = useState<CategoryColor>(project?.color ?? "teal");
  const [missingName, setMissingName] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    if (name.trim().length === 0) {
      setMissingName(true);
      return;
    }
    const callbacks = {
      onSuccess: () => {
        toast.success(t(project ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_PROJECTS_PER_USER })
            : t("errorSave"),
        ),
    };
    if (project) {
      update.mutate({ id: project.id, input: { name: name.trim(), color } }, callbacks);
    } else {
      create.mutate({ name: name.trim(), color }, callbacks);
    }
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="project-name">{t("name")}</Label>
        <Input
          id="project-name"
          dir="auto"
          autoFocus
          autoComplete="off"
          maxLength={60}
          placeholder={t("namePlaceholder")}
          value={name}
          onChange={(e) => setName(e.target.value)}
          aria-invalid={missingName}
        />
        {missingName && (
          <p role="alert" className="text-sm text-destructive">
            {tv("required")}
          </p>
        )}
      </div>

      <fieldset className="grid gap-2">
        <legend className="mb-1 text-sm font-bold">{t("color")}</legend>
        <div className="flex flex-wrap gap-2">
          {CATEGORY_COLORS.map((value) => (
            <button
              key={value}
              type="button"
              role="radio"
              aria-checked={color === value}
              aria-label={value}
              onClick={() => setColor(value)}
              className={cn(
                "grid size-9 place-items-center rounded-full border-2 text-white transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                projectColorClasses[value].swatch,
                color === value ? "border-foreground" : "border-transparent",
              )}
            >
              {color === value && <Check aria-hidden className="size-4" />}
            </button>
          ))}
        </div>
      </fieldset>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {tc("cancel")}
        </Button>
        <Button type="submit" disabled={pending}>
          {pending ? t("saving") : t("save")}
        </Button>
      </DialogFooter>
    </form>
  );
}
