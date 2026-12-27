import { ConflictException, NotFoundException } from '@nestjs/common';
import { MAX_PROJECTS_PER_USER } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { ProjectsService } from './projects.service';
import { TasksDataPurger } from './tasks-data-purger';

const created = new Date('2026-12-01T00:00:00.000Z');
const project = (over: Record<string, unknown> = {}) => ({
  id: 'p1',
  name: 'Home',
  color: 'teal',
  archivedAt: null,
  createdAt: created,
  ...over,
});

function setup() {
  const prisma = {
    taskProject: {
      findMany: vi
        .fn()
        .mockResolvedValue([project(), project({ id: 'p2', name: 'Work' })]),
      findFirst: vi.fn().mockResolvedValue(project()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(project(data))),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    task: {
      groupBy: vi
        .fn()
        .mockResolvedValue([{ projectId: 'p1', _count: { _all: 3 } }]),
    },
  };
  return { prisma, service: new ProjectsService(prisma as never) };
}

describe('ProjectsService', () => {
  it('lists the user’s projects with their open task counts', async () => {
    const { prisma, service } = setup();
    const out = await service.list('u1');
    expect(out.map((p) => [p.id, p.openTasks])).toEqual([
      ['p1', 3],
      ['p2', 0],
    ]);
    expect(prisma.taskProject.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
    expect(prisma.task.groupBy.mock.calls[0][0].where).toMatchObject({
      userId: 'u1',
      completedAt: null,
    });
  });

  it('creates with the default color and enforces the limit', async () => {
    const { prisma, service } = setup();
    const out = await service.create('u1', { name: 'Trip' });
    expect(out.color).toBe('teal');
    prisma.taskProject.count.mockResolvedValue(MAX_PROJECTS_PER_USER);
    await expect(service.create('u1', { name: 'More' })).rejects.toBeInstanceOf(
      ConflictException,
    );
  });

  it('archives and restores through the archived flag', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 'p1', { archived: true });
    expect(
      prisma.taskProject.updateMany.mock.calls[0][0].data.archivedAt,
    ).toBeInstanceOf(Date);
    await service.update('u1', 'p1', { archived: false });
    expect(
      prisma.taskProject.updateMany.mock.calls[1][0].data.archivedAt,
    ).toBeNull();
  });

  it('404s when the project is not theirs, for update and delete', async () => {
    const { prisma, service } = setup();
    prisma.taskProject.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'x', { name: 'n' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
    expect(prisma.taskProject.deleteMany).not.toHaveBeenCalled();
  });
});

describe('TasksDataPurger', () => {
  it('registers itself, erases tasks before projects and exports both', async () => {
    const order: string[] = [];
    const registry = { register: vi.fn() };
    const projects = {
      removeAllForUser: vi
        .fn()
        .mockImplementation(async () => void order.push('projects')),
    };
    const tasks = {
      removeAllForUser: vi
        .fn()
        .mockImplementation(async () => void order.push('tasks')),
      exportAll: vi.fn().mockResolvedValue({ projects: [], tasks: [] }),
    };
    const labels = {
      removeAllForUser: vi
        .fn()
        .mockImplementation(async () => void order.push('labels')),
    };
    const settings = {
      removeAllForUser: vi
        .fn()
        .mockImplementation(async () => void order.push('settings')),
      exportOne: vi.fn().mockResolvedValue({ emailReminders: true }),
    };
    const habits = {
      removeAllForUser: vi
        .fn()
        .mockImplementation(async () => void order.push('habits')),
      exportAll: vi.fn().mockResolvedValue({ habits: [], habitCheckins: [] }),
    };
    const purger = new TasksDataPurger(
      registry as never,
      projects as never,
      labels as never,
      tasks as never,
      settings as never,
      habits as never,
    );
    purger.onModuleInit();
    expect(registry.register).toHaveBeenCalledWith(purger);
    expect(purger.toolId).toBe('tasks');
    await purger.purge('u1');
    expect(order).toEqual([
      'tasks',
      'projects',
      'labels',
      'settings',
      'habits',
    ]);
    await expect(purger.export('u1')).resolves.toEqual({
      projects: [],
      tasks: [],
      settings: { emailReminders: true },
      habits: [],
      habitCheckins: [],
    });
  });
});
