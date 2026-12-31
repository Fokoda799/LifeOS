"use client";

const W = 600;
const H = 220;
const PAD = { left: 56, right: 16, top: 16, bottom: 28 };

/** A small dependency-free SVG line chart: time on x, one value on y. */
export function LineChart({
  points,
  label,
  fmt,
  dateLabel,
}: {
  points: { at: string; value: number }[];
  label: string;
  fmt: (v: number) => string;
  dateLabel: (iso: string) => string;
}) {
  const times = points.map((p) => new Date(p.at).getTime());
  const t0 = Math.min(...times);
  const t1 = Math.max(...times);
  const values = points.map((p) => p.value);
  let lo = Math.min(...values);
  let hi = Math.max(...values);
  if (hi === lo) {
    lo = Math.max(0, lo - 1);
    hi = hi + 1;
  }
  const pad = (hi - lo) * 0.1;
  lo = Math.max(0, lo - pad);
  hi += pad;
  const x = (t: number) =>
    t1 === t0
      ? (PAD.left + W - PAD.right) / 2
      : PAD.left + ((t - t0) / (t1 - t0)) * (W - PAD.left - PAD.right);
  const y = (v: number) => PAD.top + (1 - (v - lo) / (hi - lo)) * (H - PAD.top - PAD.bottom);
  const line = points.map((p, i) => `${x(times[i]!)},${y(p.value)}`).join(" ");
  const ticks = [hi, (hi + lo) / 2, lo];
  return (
    <div dir="ltr" className="overflow-x-auto">
      <svg viewBox={`0 0 ${W} ${H}`} role="img" aria-label={label} className="min-w-[420px] w-full">
        {ticks.map((v) => (
          <g key={v}>
            <line
              x1={PAD.left}
              x2={W - PAD.right}
              y1={y(v)}
              y2={y(v)}
              className="stroke-border"
              strokeDasharray="4 4"
            />
            <text
              x={PAD.left - 8}
              y={y(v) + 4}
              textAnchor="end"
              className="fill-muted-foreground text-[11px] font-bold"
            >
              {fmt(v)}
            </text>
          </g>
        ))}
        {points.length > 1 && (
          <polyline
            points={line}
            fill="none"
            strokeWidth={3}
            strokeLinejoin="round"
            strokeLinecap="round"
            className="stroke-primary"
          />
        )}
        {points.map((p, i) => (
          <circle key={p.at} cx={x(times[i]!)} cy={y(p.value)} r={4.5} className="fill-primary">
            <title>{`${dateLabel(p.at)}: ${fmt(p.value)}`}</title>
          </circle>
        ))}
        <text x={PAD.left} y={H - 6} className="fill-muted-foreground text-[11px] font-bold">
          {dateLabel(points[0]!.at)}
        </text>
        {points.length > 1 && (
          <text
            x={W - PAD.right}
            y={H - 6}
            textAnchor="end"
            className="fill-muted-foreground text-[11px] font-bold"
          >
            {dateLabel(points[points.length - 1]!.at)}
          </text>
        )}
      </svg>
    </div>
  );
}
