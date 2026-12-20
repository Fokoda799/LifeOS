"use client";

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
import { Link } from "@/i18n/navigation";
import { ApiRequestError } from "@/lib/api";
import { SettingsSection } from "./settings-section";
import { useDeleteAccount, useDownloadMyData } from "./use-account";

export function AccountSection() {
  const t = useTranslations("Settings");
  const tl = useTranslations("Legal");
  const download = useDownloadMyData();
  const [deleting, setDeleting] = useState(false);

  return (
    <SettingsSection title={t("accountTitle")} description={t("accountDescription")}>
      <div className="flex flex-wrap items-center gap-3 rounded-2xl border-2 border-border p-4">
        <div className="min-w-0 flex-1">
          <p className="font-bold">{t("exportTitle")}</p>
          <p className="text-sm text-muted-foreground">{t("exportDescription")}</p>
        </div>
        <Button
          variant="outline"
          size="sm"
          disabled={download.isPending}
          onClick={() =>
            download.mutate(undefined, {
              onSuccess: () => toast.success(t("exportDone")),
              onError: () => toast.error(t("exportError")),
            })
          }
        >
          {t("exportButton")}
        </Button>
      </div>

      <div className="flex flex-wrap items-center gap-3 rounded-2xl border-2 border-destructive/40 p-4">
        <div className="min-w-0 flex-1">
          <p className="font-bold">{t("deleteAccountTitle")}</p>
          <p className="text-sm text-muted-foreground">{t("deleteAccountDescription")}</p>
        </div>
        <Button variant="destructive" size="sm" onClick={() => setDeleting(true)}>
          {t("deleteAccountButton")}
        </Button>
      </div>

      <p className="flex flex-wrap gap-x-4 gap-y-1 text-sm">
        <Link href="/privacy" className="font-bold text-primary hover:underline">
          {tl("privacyLink")}
        </Link>
        <Link href="/terms" className="font-bold text-primary hover:underline">
          {tl("termsLink")}
        </Link>
      </p>

      <Dialog open={deleting} onOpenChange={setDeleting}>
        {deleting && <DeleteAccountContent onClose={() => setDeleting(false)} />}
      </Dialog>
    </SettingsSection>
  );
}

function DeleteAccountContent({ onClose }: { onClose: () => void }) {
  const t = useTranslations("Settings");
  const tt = useTranslations("Tools");
  const remove = useDeleteAccount();
  const [password, setPassword] = useState("");
  const [wrong, setWrong] = useState(false);

  return (
    <DialogContent className="sm:max-w-md">
      <form
        className="grid gap-4"
        onSubmit={(event) => {
          event.preventDefault();
          setWrong(false);
          remove.mutate(
            { password },
            {
              onSuccess: () => toast.success(t("deleteAccountDone")),
              onError: (error) => {
                if (error instanceof ApiRequestError && error.status === 400) setWrong(true);
                else toast.error(t("deleteAccountError"));
              },
            },
          );
        }}
      >
        <DialogHeader>
          <DialogTitle className="text-xl font-extrabold">
            {t("deleteAccountDialogTitle")}
          </DialogTitle>
          <DialogDescription>{t("deleteAccountDialogDescription")}</DialogDescription>
        </DialogHeader>
        <div className="grid gap-2">
          <Label htmlFor="delete-account-password">{t("deleteAccountPassword")}</Label>
          <Input
            id="delete-account-password"
            type="password"
            autoComplete="current-password"
            value={password}
            aria-invalid={wrong}
            onChange={(event) => setPassword(event.target.value)}
          />
          {wrong && (
            <p role="alert" className="text-sm text-destructive">
              {t("deleteAccountWrongPassword")}
            </p>
          )}
        </div>
        <DialogFooter>
          <Button type="button" variant="outline" onClick={onClose}>
            {tt("cancel")}
          </Button>
          <Button type="submit" variant="destructive" disabled={!password || remove.isPending}>
            {t("deleteAccountConfirm")}
          </Button>
        </DialogFooter>
      </form>
    </DialogContent>
  );
}
