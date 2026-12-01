"use client";

import {
  MAX_GOALS_PER_USER,
  minorToInput,
  parseAmount,
  type CategoryColor,
  type Goal,
} from "@lifeos/shared";
import { useLocale, useTranslations } from "next-intl";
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
import { ApiRequestError } from "@/lib/api";
import { CURRENCIES } from "@/lib/currencies";
import { StylePicker } from "./style-picker";
import { useCreateGoal, useUpdateGoal } from "./use-goals";

export function GoalDialog({
  open,
  goal,
  defaultCurrency,
  onOpenChange,
}: {
  open: boolean;
  /** Present when editing, absent when adding. */
  goal?: Goal;
  defaultCurrency: string;
  onOpenChange: (open: boolean) => void;
}) {
  const t = useTranslations("Money.goals");
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      {/* Dialogs render in a portal, so data-tool has to be repeated here. */}
      <DialogContent data-tool="money" className="max-h-[90dvh] overflow-y-auto sm:max-w-lg">
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {goal ? t("editTitle") : t("createTitle")}
          </DialogTitle>
          <DialogDescription>{t("dialogDescription")}</DialogDescription>
        </DialogHeader>
        <GoalForm
          goal={goal}
          defaultCurrency={defaultCurrency}
          onDone={() => onOpenChange(false)}
        />
      </DialogContent>
    </Dialog>
  );
}

function GoalForm({
  goal,
  defaultCurrency,
  onDone,
}: {
  goal?: Goal;
  defaultCurrency: string;
  onDone: () => void;
}) {
  const t = useTranslations("Money.goals");
  const tv = useTranslations("Validation");
  const locale = useLocale();
  const create = useCreateGoal();
  const update = useUpdateGoal();
  const pending = create.isPending || update.isPending;

  const [name, setName] = useState(goal?.name ?? "");
  const [currency, setCurrency] = useState(goal?.currency ?? defaultCurrency);
  const [target, setTarget] = useState(goal ? minorToInput(goal.targetAmount, goal.currency) : "");
  const [deadline, setDeadline] = useState(goal?.deadline ?? "");
  const [icon, setIcon] = useState(goal?.icon ?? "wallet");
  const [color, setColor] = useState<CategoryColor>(goal?.color ?? "teal");
  const [errors, setErrors] = useState<{ name?: boolean; target?: boolean }>({});

  const currencyNames = new Intl.DisplayNames(locale, { type: "currency" });

  function submit(event: React.FormEvent) {
    event.preventDefault();
    const minor = parseAmount(target.trim(), currency);
    const found = {
      name: name.trim().length === 0,
      target: minor === null || minor === "0",
    };
    setErrors(found);
    if (found.name || found.target || minor === null) return;

    const callbacks = {
      onSuccess: () => {
        toast.success(t(goal ? "toastSaved" : "toastCreated"));
        onDone();
      },
      onError: (error: Error) =>
        toast.error(
          error instanceof ApiRequestError && error.status === 409
            ? t("errorLimit", { max: MAX_GOALS_PER_USER })
            : t("errorSave"),
        ),
    };

    if (goal) {
      update.mutate(
        {
          id: goal.id,
          input: {
            name: name.trim(),
            icon,
            color,
            targetAmount: minor,
            deadline: deadline || null,
          },
        },
        callbacks,
      );
    } else {
      create.mutate(
        {
          name: name.trim(),
          icon,
          color,
          currency,
          targetAmount: minor,
          deadline: deadline || undefined,
        },
        callbacks,
      );
    }
  }

  return (
    <form noValidate className="grid gap-5" onSubmit={submit}>
      <div className="grid gap-2">
        <Label htmlFor="goal-name">{t("name")}</Label>
        <Input
          id="goal-name"
          dir="auto"
          autoFocus
          autoComplete="off"
          maxLength={60}
          placeholder={t("namePlaceholder")}
          value={name}
          onChange={(e) => setName(e.target.value)}
          aria-invalid={!!errors.name}
        />
        {errors.name && (
          <p role="alert" className="text-sm text-destructive">
            {tv("required")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="goal-currency">{t("currency")}</Label>
        <OptionSelect
          id="goal-currency"
          value={currency}
          onValueChange={setCurrency}
          disabled={!!goal}
          options={CURRENCIES.map((c) => ({
            value: c,
            label: c,
            description: currencyNames.of(c),
          }))}
        />
        {goal && <p className="text-sm text-muted-foreground">{t("currencyLocked")}</p>}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="goal-target">
          {t("target")}
          <bdi dir="ltr"> ({currency})</bdi>
        </Label>
        <Input
          id="goal-target"
          dir="ltr"
          inputMode="decimal"
          autoComplete="off"
          placeholder="0.00"
          value={target}
          onChange={(e) => setTarget(e.target.value)}
          aria-invalid={!!errors.target}
        />
        {errors.target && (
          <p role="alert" className="text-sm text-destructive">
            {tv("amount")}
          </p>
        )}
      </div>

      <div className="grid gap-2">
        <Label htmlFor="goal-deadline">{t("deadline")}</Label>
        <Input
          id="goal-deadline"
          type="date"
          dir="ltr"
          value={deadline}
          onChange={(e) => setDeadline(e.target.value)}
        />
        <p className="text-sm text-muted-foreground">{t("deadlineHint")}</p>
      </div>

      <StylePicker icon={icon} color={color} onIconChange={setIcon} onColorChange={setColor} />

      <DialogFooter>
        <Button type="button" variant="outline" onClick={onDone}>
          {t("cancel")}
        </Button>
        <Button type="submit" disabled={pending}>
          {goal ? (pending ? t("saving") : t("save")) : pending ? t("creating") : t("create")}
        </Button>
      </DialogFooter>
    </form>
  );
}
