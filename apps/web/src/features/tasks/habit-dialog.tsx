"use client";

import {
  CATEGORY_COLORS,
  MAX_HABITS_PER_USER,
  type CategoryColor,
  type Habit,
} from "@lifeos/shared";
import { Check } from "lucide-react";
import { useFormatter, useTranslations } from "next-intl";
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
import { useCreateHabit, useUpdateHabit } from "./use-tasks";

const ALL_DAYS = [0, 1, 2, 3, 4, 5, 6];

export function HabitDialog({
  open,
  habit,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  habit?: Habit;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Tasks.habits");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="tasks" className="sm:max-w-md">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {habit ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && <HabitForm habit={habit} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

function HabitForm({ habit, onDone }: { habit?: Habit; onDone: () => void }) {
  const t = useTranslations("Tasks.habits");
  const tc = useTranslations("Tasks");
  const tv = useTranslations("Validation");
  const format = useFormatter();
  const create = useCreateHabit();
  const update = useUpdateHabit();
  const pending = create.isPending || update.isPending;

  const [name, setName] = useState(habit?.name ?? "");
  const [color, setColor] = useState<CategoryColor>(habit?.color ?? "green");
  const [days, setDays] = useState<number[]>(habit?.days ?? ALL_DAYS);
  const [missingName, setMissingName] = useState(false);

  // 2026-01-04 is a Sunday, so index = weekday number.
  const weekday = (d: number) => format.dateTime(new Date(2026, 0, 4 + d), { weekday: "short" });

  function toggleDay(d: number) {
    setDays((cur) => (cur.includes(d) ? cur.filter((x) => x !== d) : [...cur, d]));
  }

  function submit(event: React.FormEvent) {
    event.preventDefault();
    if (name.trim().length === 0) {
      setMissingName(true);
      return;
    }
    if (days.length === 0) return;
    const callbacks = {
      onSuccess: () => {
        toast.success(t(habit ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_HABITS_PER_USER })
            : t("errorSave"),
        ),
    };
    const input = { name: name.trim(), color, days };
    if (habit) update.mutate({ id: habit.id, input }, callbacks);
    else create.mutate(input, callbacks);
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="habit-name">{t("name")}</Label>
        <Input
          id="habit-name"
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
        <legend className="mb-1 text-sm font-bold">{t("daysLabel")}</legend>
        <div className="flex flex-wrap gap-2">
          {ALL_DAYS.map((d) => (
            <button
              key={d}
              type="button"
              aria-pressed={days.includes(d)}
              onClick={() => toggleDay(d)}
              className={cn(
                "rounded-full border-2 px-3 py-1 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                days.includes(d)
                  ? "border-primary bg-primary/10 text-primary"
                  : "border-border text-muted-foreground hover:bg-muted",
              )}
            >
              {weekday(d)}
            </button>
          ))}
        </div>
        {days.length === 0 && (
          <p role="alert" className="text-sm text-destructive">
            {t("daysRequired")}
          </p>
        )}
      </fieldset>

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
