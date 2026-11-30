import type { RecurrenceFrequency } from '@lifeos/shared';

export type Schedule = {
  /** YYYY-MM-DD */
  startsOn: string;
  endsOn: string | null;
  frequency: RecurrenceFrequency;
  interval: number;
  /** How many occurrences have been created already. */
  runCount: number;
};

/** One catch-up run never creates more than this many per rule (a year of daily-ish rules). */
export const MAX_CATCH_UP = 366;

const iso = (d: Date) => d.toISOString().slice(0, 10);

/**
 * The date of occurrence number `index` (0 is `startsOn`). Always computed from the start date,
 * never from the previous occurrence, so a rule on the 31st goes 31 Jan, 28 Feb, 31 Mar.
 */
export function occurrenceDate(
  startsOn: string,
  frequency: RecurrenceFrequency,
  interval: number,
  index: number,
): string {
  const [y, m, d] = startsOn.split('-').map(Number);
  if (frequency === 'weekly') {
    return iso(new Date(Date.UTC(y, m - 1, d + index * interval * 7)));
  }
  const months = index * interval * (frequency === 'yearly' ? 12 : 1);
  const total = m - 1 + months;
  const year = y + Math.floor(total / 12);
  const month = ((total % 12) + 12) % 12;
  const lastDay = new Date(Date.UTC(year, month + 1, 0)).getUTCDate();
  return iso(new Date(Date.UTC(year, month, Math.min(d, lastDay))));
}

/** The next occurrence to create, or null when the series has ended. */
export function nextOccurrence(s: Schedule): string | null {
  const date = occurrenceDate(s.startsOn, s.frequency, s.interval, s.runCount);
  return s.endsOn && date > s.endsOn ? null : date;
}

/** Every occurrence due on or before `today` (oldest first), and what comes after them. */
export function dueOccurrences(
  s: Schedule,
  today: string,
  cap = MAX_CATCH_UP,
): { dates: string[]; nextRunOn: string | null } {
  const dates: string[] = [];
  let index = s.runCount;
  while (dates.length < cap) {
    const date = occurrenceDate(s.startsOn, s.frequency, s.interval, index);
    if (s.endsOn && date > s.endsOn) return { dates, nextRunOn: null };
    if (date > today) return { dates, nextRunOn: date };
    dates.push(date);
    index += 1;
  }
  // Hit the cap: whatever is next stays due for the following run.
  return { dates, nextRunOn: nextOccurrence({ ...s, runCount: index }) };
}

/** The run count after skipping every occurrence before `today`. Used when a rule is resumed. */
export function skipBefore(s: Schedule, today: string, limit = 10_000): number {
  let index = s.runCount;
  while (
    index - s.runCount < limit &&
    occurrenceDate(s.startsOn, s.frequency, s.interval, index) < today
  ) {
    index += 1;
  }
  return index;
}

export const todayUtc = (now = new Date()) => iso(now);
