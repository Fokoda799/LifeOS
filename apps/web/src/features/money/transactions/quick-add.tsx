"use client";

import { Plus } from "lucide-react";
import { useTranslations } from "next-intl";
import { useEffect, useState } from "react";
import { Button } from "@/components/ui/button";
import {
  Sheet,
  SheetContent,
  SheetDescription,
  SheetHeader,
  SheetTitle,
} from "@/components/ui/sheet";
import { useAccounts } from "@/features/money/accounts/use-accounts";
import { useCategories } from "@/features/money/categories/use-categories";
import { QuickAddForm } from "./quick-add-form";

/**
 * Floating "add transaction" button for every Money page, with a bottom drawer.
 * Press N anywhere (outside a field or dialog) to open it.
 */
export function QuickAdd() {
  const t = useTranslations("Money.quickAdd");
  const accountsQuery = useAccounts();
  const categoriesQuery = useCategories();
  const [open, setOpen] = useState(false);

  const accounts = accountsQuery.data?.accounts ?? [];
  const categories = categoriesQuery.data?.categories ?? [];
  // Nothing to record against until there is an account and the default categories exist.
  const ready = accounts.some((a) => a.archivedAt === null) && categories.length > 0;

  useEffect(() => {
    if (!ready) return;
    function onKeyDown(e: KeyboardEvent) {
      // e.code is the physical key, so this also works on an Arabic keyboard layout.
      if (e.code !== "KeyN" || e.ctrlKey || e.metaKey || e.altKey || e.shiftKey) return;
      if (e.defaultPrevented) return;
      const target = e.target as HTMLElement | null;
      if (target?.closest("input, textarea, select, [contenteditable='true']")) return;
      if (document.querySelector("[role='dialog']")) return;
      e.preventDefault();
      setOpen(true);
    }
    window.addEventListener("keydown", onKeyDown);
    return () => window.removeEventListener("keydown", onKeyDown);
  }, [ready]);

  if (!ready) return null;

  return (
    <>
      <Button
        size="lg"
        aria-keyshortcuts="N"
        onClick={() => setOpen(true)}
        className="fixed end-6 bottom-6 z-40 h-14 rounded-2xl px-5 shadow-lg"
      >
        <Plus aria-hidden />
        <span className="sr-only sm:not-sr-only">{t("open")}</span>
      </Button>

      <Sheet open={open} onOpenChange={setOpen}>
        {/* The drawer renders in a portal, so data-tool has to be repeated here. */}
        <SheetContent
          side="bottom"
          data-tool="money"
          className="mx-auto max-h-[92dvh] max-w-lg overflow-y-auto rounded-t-3xl border-2 border-border p-5 custom-scrollbar"
        >
          <SheetHeader className="p-0">
            <SheetTitle className="text-xl font-extrabold">{t("title")}</SheetTitle>
            <SheetDescription>
              {t("description")} {t("shortcutHint")}
            </SheetDescription>
          </SheetHeader>
          <QuickAddForm accounts={accounts} categories={categories} onDone={() => setOpen(false)} />
        </SheetContent>
      </Sheet>
    </>
  );
}
