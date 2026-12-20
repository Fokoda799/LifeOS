"use client";

import { Compass } from "lucide-react";
import { useTranslations } from "next-intl";
import { Button } from "@/components/ui/button";
import { useTour } from "./tour-provider";

export function ReplayTour() {
  const t = useTranslations("Onboarding");
  const { start } = useTour();
  return (
    <Button variant="outline" onClick={start}>
      <Compass aria-hidden />
      {t("replay")}
    </Button>
  );
}
