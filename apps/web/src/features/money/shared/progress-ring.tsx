import type { BudgetTone } from "@lifeos/shared";
import { cn } from "@/lib/utils";

const toneStroke: Record<BudgetTone, string> = {
  ok: "stroke-money",
  warning: "stroke-warning",
  over: "stroke-expense",
};

/** A circular progress meter. The ring stops at 100%; the number in the middle doesn't. */
export function ProgressRing({
  percent,
  tone,
  label,
  size = 84,
  stroke = 9,
  className,
  children,
}: {
  percent: number;
  tone: BudgetTone;
  /** Read by screen readers, since the color alone says nothing. */
  label: string;
  size?: number;
  stroke?: number;
  className?: string;
  children?: React.ReactNode;
}) {
  const radius = (size - stroke) / 2;
  const circumference = 2 * Math.PI * radius;
  const filled = (Math.min(percent, 100) / 100) * circumference;

  return (
    <div
      role="img"
      aria-label={label}
      className={cn("relative grid shrink-0 place-items-center", className)}
      style={{ width: size, height: size }}
    >
      <svg
        width={size}
        height={size}
        viewBox={`0 0 ${size} ${size}`}
        className="-rotate-90"
        aria-hidden
      >
        <circle
          cx={size / 2}
          cy={size / 2}
          r={radius}
          fill="none"
          strokeWidth={stroke}
          className="stroke-border"
        />
        <circle
          cx={size / 2}
          cy={size / 2}
          r={radius}
          fill="none"
          strokeWidth={stroke}
          strokeLinecap="round"
          strokeDasharray={`${filled} ${circumference}`}
          className={cn("transition-[stroke-dasharray] duration-500", toneStroke[tone])}
        />
      </svg>
      <span aria-hidden className="absolute text-sm font-extrabold tabular-nums">
        {children}
      </span>
    </div>
  );
}
