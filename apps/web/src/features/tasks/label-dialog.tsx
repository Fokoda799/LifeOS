"use client";

import {
  CATEGORY_COLORS,
  MAX_LABELS_PER_USER,
  type CategoryColor,
  type Label as TaskLabel,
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
import { useCreateLabel, useUpdateLabel } from "./use-tasks";

export function LabelDialog({
  open,
  label,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  label?: TaskLabel;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks.labels");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="tasks" className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {label ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && <LabelForm label={label} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function LabelForm({ label, onDone }: { label?: TaskLabel; onDone: () => void }) {
  const t = useTranslations("Tasks.labels");
  const tc = useTranslations("Tasks");
  const tv = useTranslations("Validation");
  const create = useCreateLabel();
  const update = useUpdateLabel();
  const pending = create.isPending || update.isPending;

  const [name, setName] = useState(label?.name ?? "");
  const [color, setColor] = useState<CategoryColor>(label?.color ?? "slate");
  const [missingName, setMissingName] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    if (name.trim().length === 0) {
      setMissingName(true);
      return;
    }
    const callbacks = {
      onSuccess: () => {
        toast.success(t(label ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_LABELS_PER_USER })
            : t("errorSave"),
        ),
    };
    if (label) update.mutate({ id: label.id, input: { name: name.trim(), color } }, callbacks);
    else create.mutate({ name: name.trim(), color }, callbacks);
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="label-name">{t("name")}</Label>
        <Input
          id="label-name"
          dir="auto"
          autoFocus
          autoComplete="off"
          maxLength={30}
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
