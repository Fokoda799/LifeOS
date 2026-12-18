"use client";

import * as Sentry from "@sentry/nextjs";
import { useTranslations } from "next-intl";
import { useEffect } from "react";
import { Button } from "@/components/ui/button";
import { Link } from "@/i18n/navigation";

/** Shown when a page crashes. The rest of the app keeps working. */
export default function ErrorPage({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  const t = useTranslations("Errors");

  useEffect(() => {
    Sentry.captureException(error);
  }, [error]);

  return (
    <main className="mx-auto grid min-h-dvh max-w-md content-center justify-items-center gap-4 p-6 text-center">
      <h1 className="text-2xl font-extrabold">{t("title")}</h1>
      <p className="text-muted-foreground">{t("description")}</p>
      {error.digest && (
        <p className="text-xs text-muted-foreground">
          {t("reference")} <bdi dir="ltr">{error.digest}</bdi>
        </p>
      )}
      <div className="flex gap-2">
        <Button onClick={reset}>{t("retry")}</Button>
        <Button asChild variant="outline">
          <Link href="/dashboard">{t("home")}</Link>
        </Button>
      </div>
    </main>
  );
}
