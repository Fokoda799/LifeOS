import type { Task, TaskRecurrence } from "./tasks";

/** A Date as YYYY-MM-DD in the time zone it is read in (the user's, when called in the browser). */
export function localDay(now: Date): string {
  const month = String(now.getMonth() + 1).padStart(2, "0");
  const day = String(now.getDate()).padStart(2, "0");
  return `${now.getFullYear()}-${month}-${day}`;
}

/** Moves a YYYY-MM-DD day by whole days. Calendar math, so daylight saving never shifts it. */
export function addDays(day: string, by: number): string {
  const [y, m, d] = day.split("-").map(Number);
  const out = new Date(Date.UTC(y, m - 1, d + by));
  return out.toISOString().slice(0, 10);
}

/** Moves a YYYY-MM-DD day by whole months, keeping the day of the month or the last day if it is shorter. */
export function addMonths(day: string, by: number): string {
  const [y, m, d] = day.split("-").map(Number);
  const lastDay = new Date(Date.UTC(y, m - 1 + by + 1, 0)).getUTCDate();
  return new Date(Date.UTC(y, m - 1 + by, Math.min(d, lastDay))).toISOString().slice(0, 10);
}

function step(day: string, rule: TaskRecurrence): string {
  if (rule === "daily") return addDays(day, 1);
  if (rule === "weekly") return addDays(day, 7);
  if (rule === "monthly") return addMonths(day, 1);
  // weekdays: the next Monday to Friday.
  let next = addDays(day, 1);
  for (;;) {
    const weekday = new Date(`${next}T00:00:00Z`).getUTCDay();
    if (weekday !== 0 && weekday !== 6) return next;
    next = addDays(next, 1);
  }
}

/**
 * The due day of the next copy of a repeating task: one step after `due`, and if that is still not
 * after `today` (the task was done late), the first step that is. Done early still gives the step after `due`.
 */
export function nextDueDay(due: string, rule: TaskRecurrence, today: string): string {
  let next = step(due, rule);
  while (next <= today) next = step(next, rule);
  return next;
}

export type TaskBuckets = {
  /** Open tasks due before today, oldest first. */
  overdue: Task[];
  /** Open tasks due today. */
  today: Task[];
  /** Open tasks due after today, grouped by day, earliest day first. */
  upcoming: { day: string; tasks: Task[] }[];
  /** Open tasks with no due date. */
  undated: Task[];
};

/** Splits tasks by due date relative to `today`. Done tasks are ignored. Keeps the input order inside a group. */
export function bucketTasks(tasks: Task[], today: string): TaskBuckets {
  const buckets: TaskBuckets = { overdue: [], today: [], upcoming: [], undated: [] };
  const byDay = new Map<string, Task[]>();
  for (const task of tasks) {
    if (task.completedAt !== null) continue;
    if (task.dueDate === null) buckets.undated.push(task);
    else if (task.dueDate < today) buckets.overdue.push(task);
    else if (task.dueDate === today) buckets.today.push(task);
    else byDay.set(task.dueDate, [...(byDay.get(task.dueDate) ?? []), task]);
  }
  buckets.overdue.sort((a, b) => (a.dueDate as string).localeCompare(b.dueDate as string));
  buckets.upcoming = [...byDay.entries()]
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([day, list]) => ({ day, tasks: list }));
  return buckets;
}
