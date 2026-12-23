import type { CategoryColor } from "@lifeos/shared";
import { cn } from "@/lib/utils";
import { projectColorClasses } from "./colors";

export function ProjectDot({ color, className }: { color: CategoryColor; className?: string }) {
  return (
    <span
      aria-hidden
      className={cn(
        "inline-block size-3 shrink-0 rounded-full",
        projectColorClasses[color].swatch,
        className,
      )}
    />
  );
}
