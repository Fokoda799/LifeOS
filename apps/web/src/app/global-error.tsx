"use client";

import * as Sentry from "@sentry/nextjs";
import { useEffect } from "react";

// This page replaces the whole layout, so the translation provider is not there. A tiny
// dictionary is the only way to still answer in the visitor's language.
const TEXT = {
  en: { title: "Something went wrong", retry: "Try again" },
  fr: { title: "Une erreur s’est produite", retry: "Réessayer" },
  ar: { title: "حدث خطأ ما", retry: "حاول مرة أخرى" },
} as const;

function pick() {
  const lang = typeof navigator === "undefined" ? "en" : navigator.language.slice(0, 2);
  return lang in TEXT ? TEXT[lang as keyof typeof TEXT] : TEXT.en;
}

export default function GlobalError({
  error,
  reset,
}: {
  error: Error & { digest?: string };
  reset: () => void;
}) {
  useEffect(() => {
    Sentry.captureException(error);
  }, [error]);
  const text = pick();

  return (
    <html>
      <body
        style={{
          fontFamily: "system-ui, sans-serif",
          display: "grid",
          placeItems: "center",
          minHeight: "100dvh",
          margin: 0,
          textAlign: "center",
        }}
      >
        <div>
          <h1>{text.title}</h1>
          <button
            type="button"
            onClick={reset}
            style={{ padding: "0.6rem 1.2rem", fontSize: "1rem" }}
          >
            {text.retry}
          </button>
        </div>
      </body>
    </html>
  );
}
