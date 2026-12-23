import { ConflictException, NotFoundException } from '@nestjs/common';
import { MAX_TASKS_PER_USER, TASKS_LIST_LIMIT } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { TasksService } from './tasks.service';

const now = new Date('2026-12-23T10:00:00.000Z');
const row = (over: Record<string, unknown> = {}) => ({
  id: 't1',
  projectId: null,
  title: 'Buy milk',
  notes: null,
  dueDate: null,
  completedAt: null,
  createdAt: now,
  ...over,
});

function setup() {
  const prisma = {
    task: {
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn().mockResolvedValue(row()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(row(data))),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    taskProject: {
      findFirst: vi.fn().mockResolvedValue({ id: 'p1' }),
      findMany: vi.fn().mockResolvedValue([]),
    },
  };
  return { prisma, service: new TasksService(prisma as never) };
}

describe('TasksService.list', () => {
  it('only reads the signed-in user, open tasks by default', async () => {
    const { prisma, service } = setup();
    await service.list('u1', { status: 'open' });
    expect(prisma.task.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      completedAt: null,
    });
  });

  it('filters the inbox, one project and done tasks', async () => {
    const { prisma, service } = setup();
    await service.list('u1', { status: 'done', projectId: 'inbox' });
    expect(prisma.task.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      projectId: null,
      completedAt: { not: null },
    });
    await service.list('u1', { status: 'all', projectId: 'p1' });
    expect(prisma.task.findMany.mock.calls[1][0].where).toEqual({
      userId: 'u1',
      projectId: 'p1',
    });
  });

  it('says when the list was cut', async () => {
    const { prisma, service } = setup();
    prisma.task.findMany.mockResolvedValue(
      Array.from({ length: TASKS_LIST_LIMIT + 1 }, (_, i) =>
        row({ id: `t${i}` }),
      ),
    );
    const out = await service.list('u1', { status: 'open' });
    expect(out.tasks).toHaveLength(TASKS_LIST_LIMIT);
    expect(out.truncated).toBe(true);
  });
});

describe('TasksService.create', () => {
  it('stores a day-only due date and maps it back', async () => {
    const { prisma, service } = setup();
    const out = await service.create('u1', {
      title: 'Pay rent',
      dueDate: '2026-12-31',
    });
    expect(prisma.task.create.mock.calls[0][0].data.dueDate).toEqual(
      new Date('2026-12-31T00:00:00.000Z'),
    );
    expect(out.dueDate).toBe('2026-12-31');
    expect(out.projectId).toBeNull();
  });

  it("refuses a project that isn't the user's", async () => {
    const { prisma, service } = setup();
    prisma.taskProject.findFirst.mockResolvedValue(null);
    await expect(
      service.create('u1', { title: 'x', projectId: 'someone-elses' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(prisma.taskProject.findFirst.mock.calls[0][0].where).toEqual({
      id: 'someone-elses',
      userId: 'u1',
    });
    expect(prisma.task.create).not.toHaveBeenCalled();
  });

  it('stops at the per-user limit', async () => {
    const { prisma, service } = setup();
    prisma.task.count.mockResolvedValue(MAX_TASKS_PER_USER);
    await expect(
      service.create('u1', { title: 'one more' }),
    ).rejects.toBeInstanceOf(ConflictException);
  });
});

describe('TasksService.update', () => {
  it('completes and reopens a task', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.updateMany.mock.calls[0][0].where).toEqual({
      id: 't1',
      userId: 'u1',
    });
    expect(
      prisma.task.updateMany.mock.calls[0][0].data.completedAt,
    ).toBeInstanceOf(Date);
    await service.update('u1', 't1', { completed: false });
    expect(prisma.task.updateMany.mock.calls[1][0].data.completedAt).toBeNull();
  });

  it('keeps the original completion time when marked done twice', async () => {
    const { prisma, service } = setup();
    const before = new Date('2026-12-20T08:00:00.000Z');
    prisma.task.findFirst.mockResolvedValue(row({ completedAt: before }));
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.updateMany.mock.calls[0][0].data.completedAt).toBe(
      before,
    );
  });

  it('clears notes and due date with null or an empty string', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { notes: '', dueDate: null });
    const data = prisma.task.updateMany.mock.calls[0][0].data;
    expect(data.notes).toBeNull();
    expect(data.dueDate).toBeNull();
  });

  it('404s for a task that is not theirs', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'nope', { title: 'x' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(prisma.task.updateMany).not.toHaveBeenCalled();
  });
});

describe('TasksService.remove', () => {
  it('deletes only the user’s own task', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 't1');
    expect(prisma.task.deleteMany).toHaveBeenCalledWith({
      where: { id: 't1', userId: 'u1' },
    });
  });
});
