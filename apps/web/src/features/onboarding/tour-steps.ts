/**
 * The welcome tour. To teach a new tool, add a step here and its texts under
 * `Onboarding.steps.<key>` in all three message files. A step with a `selector` is skipped
 * when that element isn't on screen (on a phone the sidebar is closed, for example), and a
 * step without one is shown as a centred card.
 */
export type TourStep = {
  key: "welcome" | "switcher" | "nav" | "tools" | "search" | "profile" | "done";
  selector?: string;
};

export const TOUR_STEPS: TourStep[] = [
  { key: "welcome" },
  { key: "switcher", selector: '[data-tour="tool-switcher"]' },
  { key: "nav", selector: '[data-tour="nav"]' },
  // Teaches how to add tools. Only the dashboard menu has this link, so it is skipped elsewhere.
  { key: "tools", selector: '[data-tour="tools-link"]' },
  { key: "search", selector: '[data-tour="search"]' },
  { key: "profile", selector: '[data-tour="user-menu"]' },
  { key: "done" },
];

export function isOnScreen(selector: string): boolean {
  const el = document.querySelector(selector);
  return !!el && el.getClientRects().length > 0;
}

/** Steps whose target is missing or hidden are dropped. */
export function availableSteps(steps: TourStep[] = TOUR_STEPS): TourStep[] {
  return steps.filter((s) => !s.selector || isOnScreen(s.selector));
}
