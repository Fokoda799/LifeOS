import type { TaskPriority } from "@lifeos/shared";

// Full class names on purpose: Tailwind only generates classes it can see in the source.
export const priorityClasses: Record<Exclude<TaskPriority, 0>, string> = {
  1: "text-cat-blue",
  2: "text-cat-amber",
  3: "text-cat-red",
};
