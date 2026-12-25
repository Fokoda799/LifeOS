import type { Label } from "@lifeos/shared";
import { cn } from "@/lib/utils";
import { projectColorClasses } from "./colors";

export function LabelChip({ label, className }: { label: Label; className?: string }) {
  return (
    <span
      className={cn(
        "inline-flex max-w-40 items-center rounded-full px-2.5 py-0.5 text-xs font-bold",
        projectColorClasses[label.color].tint,
        className,
      )}
    >
      <bdi className="truncate">{label.name}</bdi>
    </span>
  );
}
