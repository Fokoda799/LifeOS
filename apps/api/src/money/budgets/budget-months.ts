/** "2026-11" -> 2026-11-01 at UTC midnight, the value stored in the date columns. */
export function monthStart(month: string): Date {
  const [year, m] = month.split('-').map(Number);
  return new Date(Date.UTC(year, m - 1, 1));
}

export function toMonth(date: Date): string {
  return date.toISOString().slice(0, 7);
}

export function addMonths(month: string, by: number): string {
  const d = monthStart(month);
  d.setUTCMonth(d.getUTCMonth() + by);
  return toMonth(d);
}
