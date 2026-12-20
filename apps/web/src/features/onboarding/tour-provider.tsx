"use client";

import { driver, type Driver } from "driver.js";
import "driver.js/dist/driver.css";
import "./tour.css";
import { useTranslations } from "next-intl";
import { createContext, useCallback, useContext, useEffect, useMemo, useRef } from "react";
import { useMe } from "@/features/auth/use-auth";
import { useUpdateProfile } from "@/features/settings/use-update-profile";
import { availableSteps } from "./tour-steps";

const TourContext = createContext<{ start: () => void }>({ start: () => {} });

/** `const { start } = useTour()` replays the tour, for example from Settings. */
export function useTour() {
  return useContext(TourContext);
}

/** Wait for the shell to paint before pointing at it. */
const AUTO_START_DELAY_MS = 700;

export function TourProvider({ children }: { children: React.ReactNode }) {
  const t = useTranslations("Onboarding");
  const { data: user } = useMe();
  const { mutate: saveProfile } = useUpdateProfile();
  const active = useRef<Driver | null>(null);
  const unmounting = useRef(false);
  const autoStarted = useRef(false);

  // The latest values, read when the tour ends, without restarting it on every render.
  const latest = useRef({ done: user?.onboardingCompleted ?? false, saveProfile });
  useEffect(() => {
    latest.current = { done: user?.onboardingCompleted ?? false, saveProfile };
  });

  const start = useCallback(() => {
    if (active.current) return;
    const steps = availableSteps();
    if (steps.length < 2) return;

    const tour = driver({
      showProgress: true,
      progressText: "{{current}} / {{total}}",
      nextBtnText: t("next"),
      prevBtnText: t("back"),
      doneBtnText: t("done"),
      popoverClass: "lifeos-tour",
      overlayOpacity: 0.55,
      stagePadding: 6,
      stageRadius: 14,
      allowClose: true,
      steps: steps.map((s) => ({
        element: s.selector,
        popover: {
          title: t(`steps.${s.key}.title`),
          description: t(`steps.${s.key}.description`),
        },
      })),
      // Closing, skipping and finishing all end here: the tour is skippable, so any exit counts.
      onDestroyed: () => {
        active.current = null;
        if (!unmounting.current && !latest.current.done) {
          latest.current.saveProfile({ onboardingCompleted: true });
        }
      },
    });
    active.current = tour;
    tour.drive();
  }, [t]);

  // First visit: start once, as soon as we know the user hasn't seen the tour.
  const needsTour = user ? !user.onboardingCompleted : false;
  useEffect(() => {
    if (!needsTour || autoStarted.current) return;
    // Marked when it really starts, not when it is scheduled: a re-render (or React strict mode)
    // clears the timer below, and the next run has to be able to schedule it again.
    const id = window.setTimeout(() => {
      autoStarted.current = true;
      start();
    }, AUTO_START_DELAY_MS);
    return () => window.clearTimeout(id);
  }, [needsTour, start]);

  useEffect(() => {
    unmounting.current = false;
    return () => {
      unmounting.current = true;
      active.current?.destroy();
    };
  }, []);

  const value = useMemo(() => ({ start }), [start]);
  return <TourContext.Provider value={value}>{children}</TourContext.Provider>;
}
