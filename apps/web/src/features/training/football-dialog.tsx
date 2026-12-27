"use client";

import {
  FOOTBALL_KINDS,
  MAX_FOOTBALL_ENTRIES_PER_USER,
  localDay,
  type FootballEntry,
  type FootballKind,
} from "@lifeos/shared";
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
import { OptionSelect } from "@/components/ui/select";
import { Textarea } from "@/components/ui/textarea";
import { ApiRequestError } from "@/lib/api";
import { cn } from "@/lib/utils";
import { useCreateFootball, useUpdateFootball } from "./use-football";

export function FootballDialog({
  open,
  entry,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  entry?: FootballEntry;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Training.football");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent data-tool="training" className="max-h-[90vh] overflow-y-auto sm:max-w-md">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {entry ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        {open && <FootballForm entry={entry} onDone={() => onOpenChange(false)} />}
      </DialogContent>
    </Dialog>
  );
}

const INTENSITIES = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] as const;
const level = (n: number) => (n <= 3 ? "easy" : n <= 6 ? "moderate" : n <= 8 ? "hard" : "max");

function FootballForm({ entry, onDone }: { entry?: FootballEntry; onDone: () => void }) {
  const t = useTranslations("Training.football");
  const create = useCreateFootball();
  const update = useUpdateFootball();
  const pending = create.isPending || update.isPending;
  const today = localDay(new Date());

  const [date, setDate] = useState(entry?.date ?? today);
  const [kind, setKind] = useState<FootballKind>(entry?.kind ?? "team_training");
  const [minutes, setMinutes] = useState(entry ? String(entry.durationMinutes) : "90");
  const [intensity, setIntensity] = useState<number>(entry?.intensity ?? 6);
  const [km, setKm] = useState(entry?.distanceKm == null ? "" : String(entry.distanceKm));
  const [notes, setNotes] = useState(entry?.notes ?? "");
  const [invalid, setInvalid] = useState(false);

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const durationMinutes = Number(minutes);
    const distanceKm = km.trim() === "" ? null : Number(km.replace(",", "."));
    if (
      !date ||
      !Number.isInteger(durationMinutes) ||
      durationMinutes < 1 ||
      durationMinutes > 600 ||
      (distanceKm !== null && (Number.isNaN(distanceKm) || distanceKm < 0 || distanceKm > 100))
    ) {
      setInvalid(true);
      return;
    }
    setInvalid(false);
    const callbacks = {
      onSuccess: () => {
        toast.success(t(entry ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_FOOTBALL_ENTRIES_PER_USER })
            : t("errorSave"),
        ),
    };
    const base = { date, kind, durationMinutes, intensity, distanceKm };
    if (entry)
      update.mutate({ id: entry.id, input: { ...base, notes: notes.trim() || null } }, callbacks);
    else create.mutate({ ...base, notes: notes.trim() || undefined }, callbacks);
  }

  return (
    <form noValidate className="grid gap-4" onSubmit={submit}>
      <div className="grid grid-cols-2 gap-3">
        <div className="grid gap-2">
          <Label htmlFor="fb-date">{t("date")}</Label>
          <Input
            id="fb-date"
            type="date"
            dir="ltr"
            max={today}
            value={date}
            onChange={(e) => setDate(e.target.value)}
            aria-invalid={invalid && !date}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="fb-kind">{t("kind")}</Label>
          <OptionSelect
            id="fb-kind"
            value={kind}
            onValueChange={(v) => setKind(v as FootballKind)}
            options={FOOTBALL_KINDS.map((k) => ({ value: k, label: t(`kinds.${k}`) }))}
          />
        </div>
      </div>

      <div className="grid grid-cols-2 gap-3">
        <div className="grid gap-2">
          <Label htmlFor="fb-minutes">{t("minutes")}</Label>
          <Input
            id="fb-minutes"
            inputMode="numeric"
            dir="ltr"
            value={minutes}
            onChange={(e) => setMinutes(e.target.value)}
          />
        </div>
        <div className="grid gap-2">
          <Label htmlFor="fb-km">{t("distance")}</Label>
          <Input
            id="fb-km"
            inputMode="decimal"
            dir="ltr"
            placeholder={t("optional")}
            value={km}
            onChange={(e) => setKm(e.target.value)}
          />
        </div>
      </div>
      {invalid && (
        <p role="alert" className="text-sm text-destructive">
          {t("errorNumbers")}
        </p>
      )}

      <fieldset className="grid gap-2">
        <legend className="mb-1 text-sm font-bold">{t("intensity")}</legend>
        <div role="radiogroup" className="grid grid-cols-10 gap-1">
          {INTENSITIES.map((n) => (
            <button
              key={n}
              type="button"
              role="radio"
              aria-checked={intensity === n}
              aria-label={`${n}`}
              onClick={() => setIntensity(n)}
              className={cn(
                "h-10 rounded-lg border-2 text-sm font-bold transition-colors focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary",
                intensity === n
                  ? "border-primary bg-primary text-primary-foreground"
                  : "border-border text-muted-foreground hover:bg-muted",
              )}
            >
              {n}
            </button>
          ))}
        </div>
        <p className="text-sm text-muted-foreground" aria-live="polite">
          {intensity} · {t(`levels.${level(intensity)}`)}
        </p>
      </fieldset>

      <div className="grid gap-2">
        <Label htmlFor="fb-notes">{t("notes")}</Label>
        <Textarea
          id="fb-notes"
          dir="auto"
          maxLength={500}
          placeholder={t("notesPlaceholder")}
          value={notes}
          onChange={(e) => setNotes(e.target.value)}
        />
      </div>

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={pending}>
          {pending ? t("saving") : t("save")}
        </Button>
      </DialogFooter>
    </form>
  );
}
