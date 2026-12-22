"use client";

import { FEEDBACK_CATEGORIES, FEEDBACK_MAX_LENGTH, type FeedbackCategory } from "@lifeos/shared";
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
import { Label } from "@/components/ui/label";
import { Textarea } from "@/components/ui/textarea";
import { cn } from "@/lib/utils";
import { useSendFeedback } from "./use-send-feedback";

export function FeedbackDialog({
  open,
  onOpenChange,
}: {
  open: boolean;
  onOpenChange: (open: boolean) => void;
}) {
  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      {open && <FeedbackForm onClose={() => onOpenChange(false)} />}
    </Dialog>
  );
}

function FeedbackForm({ onClose }: { onClose: () => void }) {
  const t = useTranslations("Feedback");
  const tt = useTranslations("Tools");
  const send = useSendFeedback();
  const [category, setCategory] = useState<FeedbackCategory>("idea");
  const [message, setMessage] = useState("");
  const tooShort = message.trim().length < 5;

  return (
    <DialogContent className="sm:max-w-md">
      <form
        className="grid gap-4"
        onSubmit={(event) => {
          event.preventDefault();
          send.mutate(
            // The screen it was sent from, so bugs are easier to reproduce.
            { category, message, page: window.location.pathname },
            {
              onSuccess: () => {
                toast.success(t("thanks"));
                onClose();
              },
              onError: () => toast.error(t("error")),
            },
          );
        }}
      >
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">{t("title")}</DialogTitle>
          <DialogDescription>{t("description")}</DialogDescription>
        </DialogHeader>
        <div role="radiogroup" aria-label={t("categoryLabel")} className="flex flex-wrap gap-2">
          {FEEDBACK_CATEGORIES.map((value) => (
            <button
              key={value}
              type="button"
              role="radio"
              aria-checked={category === value}
              onClick={() => setCategory(value)}
              className={cn(
                "rounded-full border-2 px-4 py-1.5 text-sm font-bold transition-colors",
                category === value
                  ? "border-primary bg-primary/10 text-primary"
                  : "border-border text-muted-foreground hover:bg-muted",
              )}
            >
              {t(`category.${value}`)}
            </button>
          ))}
        </div>
        <div className="grid gap-2">
          <Label htmlFor="feedback-message">{t("messageLabel")}</Label>
          <Textarea
            id="feedback-message"
            rows={5}
            maxLength={FEEDBACK_MAX_LENGTH}
            placeholder={t(`placeholder.${category}`)}
            value={message}
            onChange={(event) => setMessage(event.target.value)}
          />
        </div>
        <DialogFooter>
          <Button type="button" variant="outline" onClick={onClose}>
            {tt("cancel")}
          </Button>
          <Button type="submit" disabled={tooShort || send.isPending}>
            {t("send")}
          </Button>
        </DialogFooter>
      </form>
    </DialogContent>
  );
}
