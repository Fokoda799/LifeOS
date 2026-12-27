import {
  BadRequestException,
  ConflictException,
  NotFoundException,
} from '@nestjs/common';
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
  status: 'todo',
  recurrence: null,
  priority: 0,
  parentId: null,
  labels: [],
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
        .mockImplementation(({ data }) =>
          Promise.resolve(row({ ...data, labels: [] })),
        ),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    taskProject: {
      findFirst: vi.fn().mockResolvedValue({ id: 'p1' }),
      findMany: vi.fn().mockResolvedValue([]),
    },
    taskLabel: {
      count: vi.fn().mockResolvedValue(1),
      findMany: vi.fn().mockResolvedValue([]),
    },
    taskLabelLink: {
      deleteMany: vi.fn().mockReturnValue('delete-links'),
      createMany: vi.fn().mockReturnValue('create-links'),
    },
    $transaction: vi.fn().mockResolvedValue([]),
  };
  return { prisma, service: new TasksService(prisma as never) };
}

describe('TasksService.list', () => {
  it('only reads the signed-in user, open tasks by default', async () => {
    const { prisma, service } = setup();
    await service.list('u1', { status: 'open' });
    expect(prisma.task.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      parentId: null,
      completedAt: null,
    });
  });

  it('filters the inbox, one project and done tasks', async () => {
    const { prisma, service } = setup();
    await service.list('u1', { status: 'done', projectId: 'inbox' });
    expect(prisma.task.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      parentId: null,
      projectId: null,
      completedAt: { not: null },
    });
    await service.list('u1', { status: 'all', projectId: 'p1' });
    expect(prisma.task.findMany.mock.calls[1][0].where).toEqual({
      userId: 'u1',
      parentId: null,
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

describe('TasksService.list: labels, priorities and subtasks', () => {
  it('filters by label and puts the most important first within a day', async () => {
    const { prisma, service } = setup();
    await service.list('u1', { status: 'open', labelId: 'l1' });
    const call = prisma.task.findMany.mock.calls[0][0];
    expect(call.where.labels).toEqual({ some: { labelId: 'l1' } });
    expect(call.orderBy).toContainEqual({ priority: 'desc' });
    const order = call.orderBy.map((o: object) => Object.keys(o)[0]);
    expect(order.indexOf('dueDate')).toBeLessThan(order.indexOf('priority'));
  });

  it('returns label ids, priority and subtask progress', async () => {
    const { prisma, service } = setup();
    prisma.task.findMany
      .mockResolvedValueOnce([
        row({ priority: 3, labels: [{ labelId: 'l1' }, { labelId: 'l2' }] }),
      ])
      .mockResolvedValueOnce([
        { parentId: 't1', completedAt: now },
        { parentId: 't1', completedAt: null },
        { parentId: 't1', completedAt: null },
      ]);
    const { tasks } = await service.list('u1', { status: 'open' });
    expect(tasks[0]).toMatchObject({
      priority: 3,
      labelIds: ['l1', 'l2'],
      subtasks: { total: 3, done: 1 },
    });
    expect(prisma.task.findMany.mock.calls[1][0].where).toEqual({
      userId: 'u1',
      parentId: { in: ['t1'] },
    });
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

describe('TasksService recurrence', () => {
  const finishing = (over: Record<string, unknown> = {}) =>
    row({
      recurrence: 'weekly',
      dueDate: new Date('2026-12-20T00:00:00.000Z'),
      labels: [{ labelId: 'l1' }],
      ...over,
    });

  it('creates the next task when a repeating task is finished', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(finishing());
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.updateMany.mock.calls[0][0].where).toEqual({
      id: 't1',
      userId: 'u1',
      status: { not: 'done' },
    });
    expect(prisma.task.create).toHaveBeenCalledTimes(1);
    const data = prisma.task.create.mock.calls[0][0].data;
    expect(data).toMatchObject({
      userId: 'u1',
      title: 'Buy milk',
      recurrence: 'weekly',
      labels: { create: [{ labelId: 'l1' }] },
    });
    // One week after the old due day, and never in the past.
    expect(data.dueDate.toISOString().slice(0, 10) > '2026-12-20').toBe(true);
    expect(data.status).toBeUndefined();
  });

  it('does nothing extra for a plain task, a reopen or a lost race', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.create).not.toHaveBeenCalled();

    prisma.task.findFirst.mockResolvedValue(
      finishing({ status: 'done', completedAt: now }),
    );
    await service.update('u1', 't1', { completed: false });
    expect(prisma.task.create).not.toHaveBeenCalled();

    prisma.task.findFirst.mockResolvedValue(finishing());
    prisma.task.updateMany.mockResolvedValue({ count: 0 });
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.create).not.toHaveBeenCalled();
  });

  it('skips the next task when the user is at the task limit', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(finishing());
    prisma.task.count.mockResolvedValue(MAX_TASKS_PER_USER);
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.create).not.toHaveBeenCalled();
  });

  it('needs a due date to repeat', async () => {
    const { prisma, service } = setup();
    await expect(
      service.update('u1', 't1', { recurrence: 'daily' }),
    ).rejects.toBeInstanceOf(BadRequestException);
    prisma.task.findFirst.mockResolvedValue(finishing());
    await expect(
      service.update('u1', 't1', { dueDate: null }),
    ).rejects.toBeInstanceOf(BadRequestException);
    await expect(
      service.create('u1', { title: 'x', recurrence: 'daily' }),
    ).rejects.toBeInstanceOf(BadRequestException);
    await expect(
      service.create('u1', {
        title: 'x',
        parentId: 'p',
        dueDate: '2026-12-30',
        recurrence: 'daily',
      }),
    ).rejects.toBeInstanceOf(BadRequestException);
  });

  it('stops repeating with null and creates repeating tasks', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(finishing());
    await service.update('u1', 't1', { recurrence: null });
    expect(prisma.task.updateMany.mock.calls[0][0].data.recurrence).toBeNull();
    await service.create('u1', {
      title: 'Water plants',
      dueDate: '2026-12-30',
      recurrence: 'daily',
    });
    expect(prisma.task.create.mock.calls[0][0].data.recurrence).toBe('daily');
  });
});

describe('TasksService.update', () => {
  it('completes and reopens a task', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.updateMany.mock.calls[0][0].where).toEqual({
      id: 't1',
      userId: 'u1',
      status: { not: 'done' },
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

  it('moves a task between columns, keeping status and completedAt in step', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { status: 'doing' });
    expect(prisma.task.updateMany.mock.calls[0][0].data).toMatchObject({
      status: 'doing',
      completedAt: null,
    });
    await service.update('u1', 't1', { status: 'done' });
    const done = prisma.task.updateMany.mock.calls[1][0].data;
    expect(done.status).toBe('done');
    expect(done.completedAt).toBeInstanceOf(Date);
  });

  it('reopens a done task into To do and a started one stays started', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(
      row({ status: 'done', completedAt: now }),
    );
    await service.update('u1', 't1', { status: 'doing' });
    expect(prisma.task.updateMany.mock.calls[0][0].data).toMatchObject({
      status: 'doing',
      completedAt: null,
    });
    await service.update('u1', 't1', { completed: false });
    expect(prisma.task.updateMany.mock.calls[1][0].data.status).toBe('todo');
    prisma.task.findFirst.mockResolvedValue(row({ status: 'doing' }));
    await service.update('u1', 't1', { completed: true });
    expect(prisma.task.updateMany.mock.calls[2][0].data.status).toBe('done');
    await service.update('u1', 't1', { completed: false });
    expect(prisma.task.updateMany.mock.calls[3][0].data.status).toBe('doing');
  });

  it('rejects completed and status together, and a status on a subtask', async () => {
    const { prisma, service } = setup();
    await expect(
      service.update('u1', 't1', { completed: true, status: 'done' }),
    ).rejects.toBeInstanceOf(BadRequestException);
    prisma.task.findFirst.mockResolvedValue(row({ parentId: 'p' }));
    await expect(
      service.update('u1', 't1', { status: 'doing' }),
    ).rejects.toBeInstanceOf(BadRequestException);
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

describe('TasksService labels and priority', () => {
  it('files a new task with its own labels and priority', async () => {
    const { prisma, service } = setup();
    prisma.taskLabel.count.mockResolvedValue(2);
    await service.create('u1', {
      title: 'x',
      priority: 2,
      labelIds: ['l1', 'l1', 'l2'],
    });
    const data = prisma.task.create.mock.calls[0][0].data;
    expect(data.priority).toBe(2);
    expect(data.labels.create).toEqual([{ labelId: 'l1' }, { labelId: 'l2' }]);
  });

  it("refuses labels that aren't the user's", async () => {
    const { prisma, service } = setup();
    prisma.taskLabel.count.mockResolvedValue(0);
    await expect(
      service.create('u1', { title: 'x', labelIds: ['theirs'] }),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(prisma.taskLabel.count.mock.calls[0][0].where).toEqual({
      id: { in: ['theirs'] },
      userId: 'u1',
    });
    expect(prisma.task.create).not.toHaveBeenCalled();
  });

  it('replaces the labels of an existing task in one transaction', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { labelIds: ['l1'], priority: 1 });
    expect(prisma.$transaction).toHaveBeenCalledTimes(1);
    expect(prisma.taskLabelLink.deleteMany).toHaveBeenCalledWith({
      where: { taskId: 't1' },
    });
    expect(prisma.taskLabelLink.createMany).toHaveBeenCalledWith({
      data: [{ taskId: 't1', labelId: 'l1' }],
    });
  });

  it('clears all labels with an empty list', async () => {
    const { prisma, service } = setup();
    prisma.taskLabel.count.mockResolvedValue(0);
    await service.update('u1', 't1', { labelIds: [] });
    expect(prisma.taskLabelLink.deleteMany).toHaveBeenCalled();
    expect(prisma.taskLabelLink.createMany).toHaveBeenCalledWith({ data: [] });
  });
});

describe('TasksService subtasks', () => {
  it('adds a subtask to a top-level task of the user, with only a title and notes', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue({ id: 't1' });
    const out = await service.create('u1', {
      title: 'Call the plumber',
      parentId: 't1',
      priority: 3,
      dueDate: '2026-12-31',
    });
    expect(prisma.task.findFirst.mock.calls[0][0].where).toEqual({
      id: 't1',
      userId: 'u1',
      parentId: null,
    });
    expect(prisma.task.create.mock.calls[0][0].data).toEqual({
      userId: 'u1',
      parentId: 't1',
      title: 'Call the plumber',
      notes: null,
    });
    expect(out.parentId).toBe('t1');
  });

  it('refuses a parent that is missing, someone else’s, or itself a subtask', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(null);
    await expect(
      service.create('u1', { title: 'x', parentId: 'nope' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(prisma.task.create).not.toHaveBeenCalled();
  });

  it('stops at 50 subtasks per task', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue({ id: 't1' });
    prisma.task.count.mockResolvedValueOnce(10).mockResolvedValueOnce(50);
    await expect(
      service.create('u1', { title: 'x', parentId: 't1' }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('only lets a subtask change its title, notes and done state', async () => {
    const { prisma, service } = setup();
    prisma.task.findFirst.mockResolvedValue(row({ parentId: 't0' }));
    await expect(
      service.update('u1', 't1', { priority: 3 }),
    ).rejects.toBeInstanceOf(BadRequestException);
    await expect(
      service.update('u1', 't1', { dueDate: '2026-12-31' }),
    ).rejects.toBeInstanceOf(BadRequestException);
    await service.update('u1', 't1', { title: 'renamed', completed: true });
    expect(prisma.task.updateMany).toHaveBeenCalledTimes(1);
  });

  it('lists the subtasks of a task the user owns, oldest first', async () => {
    const { prisma, service } = setup();
    prisma.task.findMany.mockResolvedValue([row({ id: 's1', parentId: 't1' })]);
    const out = await service.subtasks('u1', 't1');
    expect(out[0].parentId).toBe('t1');
    expect(prisma.task.findMany.mock.calls[0][0]).toMatchObject({
      where: { userId: 'u1', parentId: 't1' },
      orderBy: { createdAt: 'asc' },
    });
  });
});
