import type { CategoryColor, Project, Task } from '@lifeos/shared';

type ProjectRow = {
  id: string;
  name: string;
  color: string;
  archivedAt: Date | null;
  createdAt: Date;
};

type TaskRow = {
  id: string;
  projectId: string | null;
  title: string;
  notes: string | null;
  dueDate: Date | null;
  completedAt: Date | null;
  createdAt: Date;
};

/** A calendar day ("2026-12-24") stored as UTC midnight. */
export const toDbDay = (day: string) => new Date(`${day}T00:00:00.000Z`);
const fromDbDay = (date: Date) => date.toISOString().slice(0, 10);

export function toProjectDto(row: ProjectRow, openTasks = 0): Project {
  return {
    id: row.id,
    name: row.name,
    color: row.color as CategoryColor,
    openTasks,
    archivedAt: row.archivedAt ? row.archivedAt.toISOString() : null,
    createdAt: row.createdAt.toISOString(),
  };
}

export function toTaskDto(row: TaskRow): Task {
  return {
    id: row.id,
    projectId: row.projectId,
    title: row.title,
    notes: row.notes,
    dueDate: row.dueDate ? fromDbDay(row.dueDate) : null,
    completedAt: row.completedAt ? row.completedAt.toISOString() : null,
    createdAt: row.createdAt.toISOString(),
  };
}
