"use client";

import { Mail } from "lucide-react";
import { useTranslations } from "next-intl";
import { toast } from "sonner";
import { cn } from "@/lib/utils";
import { useTaskSettings, useUpdateTaskSettings } from "./use-tasks";

/** One switch: an email every morning with what is due today or overdue. */
export function ReminderSettings() {
  const t = useTranslations("Tasks.reminders");
  const settings = useTaskSettings();
  const update = useUpdateTaskSettings();
  const on = settings.data?.emailReminders ?? false;

  function toggle() {
    update.mutate(
      { emailReminders: !on },
      {
        onSuccess: (data) => toast.success(data.emailReminders ? t("toastOn") : t("toastOff")),
        onError: () => toast.error(t("error")),
      },
    );
  }

  return (
    <section className="flex items-center gap-3 rounded-2xl border-2 border-border bg-card p-4">
      <span className="grid size-10 shrink-0 place-items-center rounded-xl bg-primary/10 text-primary">
        <Mail aria-hidden className="size-5" />
      </span>
      <div className="min-w-0 flex-1">
        <h2 id="reminder-title" className="text-base font-extrabold">
          {t("title")}
        </h2>
        <p className="text-sm text-muted-foreground">{t("description")}</p>
      </div>
      <button
        type="button"
        role="switch"
        aria-checked={on}
        aria-labelledby="reminder-title"
        disabled={settings.isPending || update.isPending}
        onClick={toggle}
        className={cn(
          "relative h-7 w-12 shrink-0 rounded-full border-2 transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary disabled:opacity-60",
          on ? "border-primary bg-primary" : "border-border bg-muted",
        )}
      >
        <span
          className={cn(
            "absolute top-0.5 size-5 rounded-full bg-white shadow transition-all",
            on ? "start-6" : "start-0.5",
          )}
        />
      </button>
    </section>
  );
}
