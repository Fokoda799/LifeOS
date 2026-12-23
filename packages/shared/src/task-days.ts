import type { Task } from "./tasks";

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
