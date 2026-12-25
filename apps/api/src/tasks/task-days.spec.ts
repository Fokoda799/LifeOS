import { addDays, bucketTasks, localDay, type Task } from '@lifeos/shared';
import { describe, expect, it } from 'vitest';

const task = (id: string, dueDate: string | null, done = false): Task => ({
  id,
  projectId: null,
  title: id,
  notes: null,
  dueDate,
  completedAt: done ? '2026-12-01T00:00:00.000Z' : null,
  status: done ? 'done' : 'todo',
  priority: 0,
  labelIds: [],
  parentId: null,
  subtasks: { total: 0, done: 0 },
  createdAt: '2026-12-01T00:00:00.000Z',
});

describe('localDay', () => {
  it('uses the local calendar day, zero padded', () => {
    expect(localDay(new Date(2026, 0, 5, 23, 59))).toBe('2026-01-05');
    expect(localDay(new Date(2026, 11, 31, 0, 1))).toBe('2026-12-31');
  });
});

describe('addDays', () => {
  it('crosses month and year ends and leap days', () => {
    expect(addDays('2026-12-31', 1)).toBe('2027-01-01');
    expect(addDays('2028-02-28', 1)).toBe('2028-02-29');
    expect(addDays('2026-03-01', -1)).toBe('2026-02-28');
    expect(addDays('2026-12-23', 0)).toBe('2026-12-23');
  });
});

describe('bucketTasks', () => {
  const today = '2026-12-23';
  const all = [
    task('late-new', '2026-12-22'),
    task('late-old', '2026-12-01'),
    task('now', today),
    task('later-b', '2026-12-30'),
    task('later-a', '2026-12-24'),
    task('later-a2', '2026-12-24'),
    task('someday', null),
    task('finished', '2026-12-10', true),
  ];

  it('splits open tasks by their due date', () => {
    const b = bucketTasks(all, today);
    expect(b.overdue.map((t) => t.id)).toEqual(['late-old', 'late-new']);
    expect(b.today.map((t) => t.id)).toEqual(['now']);
    expect(b.undated.map((t) => t.id)).toEqual(['someday']);
  });

  it('groups upcoming tasks by day, earliest first, keeping list order inside a day', () => {
    const b = bucketTasks(all, today);
    expect(b.upcoming.map((g) => [g.day, g.tasks.map((t) => t.id)])).toEqual([
      ['2026-12-24', ['later-a', 'later-a2']],
      ['2026-12-30', ['later-b']],
    ]);
  });

  it('ignores done tasks everywhere', () => {
    const b = bucketTasks(all, today);
    const ids = [
      ...b.overdue,
      ...b.today,
      ...b.undated,
      ...b.upcoming.flatMap((g) => g.tasks),
    ].map((t) => t.id);
    expect(ids).not.toContain('finished');
  });
});
