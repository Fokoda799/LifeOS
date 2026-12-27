"use client";

import { EXERCISE_CATALOG, MUSCLE_GROUPS, type Exercise } from "@lifeos/shared";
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
import { cn } from "@/lib/utils";
import { useAddCatalogExercises } from "./use-exercises";

export function CatalogDialog({
  open,
  owned,
  onOpenChange,
}: {
  open: boolean;
  /** The user's exercises: the ones from the starter list are shown as already added. */
  owned: Exercise[];
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.catalogDialog");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="training" className="max-h-[90vh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">{t("title")}</DialogTitle>
          <DialogDescription>{t("description")}</DialogDescription>
        </DialogHeader>
        {open && <CatalogForm owned={owned} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function CatalogForm({ owned, onDone }: { owned: Exercise[]; onDone: () => void }) {
  const t = useTranslations("Training.catalogDialog");
  const tt = useTranslations("Training");
  const tc = useTranslations("Training.exercises");
  const add = useAddCatalogExercises();
  const have = new Set(owned.map((e) => e.catalogSlug).filter(Boolean));
  const [picked, setPicked] = useState<Set<string>>(new Set());

  function toggle(slug: string) {
    setPicked((cur) => {
      const next = new Set(cur);
      if (next.has(slug)) next.delete(slug);
      else next.add(slug);
      return next;
    });
  }

  function submit() {
    add.mutate(
      {
        items: [...picked].map((slug) => ({
          slug,
          name: tt(`catalog.${slug}` as Parameters<typeof tt>[0]),
        })),
      },
      {
        onSuccess: () => {
          toast.success(t("toastAdded", { count: picked.size }));
          onDone();
        },
        onError: () => toast.error(t("errorAdd")),
      },
    );
  }

  return (
    <div className="grid gap-5">
      {MUSCLE_GROUPS.map((group) => (
        <fieldset key={group} className="grid gap-2">
          <legend className="mb-1 text-sm font-extrabold text-muted-foreground">
            {tt(`muscle.${group}`)}
          </legend>
          <div className="grid gap-2 sm:grid-cols-2">
            {EXERCISE_CATALOG.filter((e) => e.muscleGroup === group).map((e) => {
              const added = have.has(e.slug);
              const on = added || picked.has(e.slug);
              return (
                <button
                  key={e.slug}
                  type="button"
                  role="checkbox"
                  aria-checked={on}
                  disabled={added}
                  onClick={() => toggle(e.slug)}
                  className={cn(
                    "flex items-center gap-2 rounded-xl border-2 px-3 py-2 text-start text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                    on
                      ? "border-primary bg-primary/10 text-primary"
                      : "border-border hover:bg-muted",
                    added && "opacity-60",
                  )}
                >
                  <span
                    className={cn(
                      "grid size-5 shrink-0 place-items-center rounded-md border-2",
                      on ? "border-primary bg-primary text-primary-foreground" : "border-border",
                    )}
                  >
                    {on && <Check aria-hidden className="size-3.5" />}
                  </span>
                  <span className="min-w-0 flex-1">
                    {tt(`catalog.${e.slug}` as Parameters<typeof tt>[0])}
                  </span>
                  {added && <span className="text-xs font-normal">{t("added")}</span>}
                </button>
              );
            })}
          </div>
        </fieldset>
      ))}
      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {tc("cancel")}
        </Button>
        <Button type="button" disabled={picked.size === 0 || add.isPending} onClick={submit}>
          {t("add", { count: picked.size })}
        </Button>
      </DialogFooter>
    </div>
  );
}
