import { ConflictException, NotFoundException } from '@nestjs/common';
import { MAX_EXERCISES_PER_USER, EXERCISE_CATALOG } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { ExercisesService } from './exercises.service';
import { TrainingDataPurger } from './training-data-purger';

const created = new Date('2026-12-01T00:00:00.000Z');
const row = (over: Record<string, unknown> = {}) => ({
  id: 'e1',
  name: 'Bench press',
  muscleGroup: 'chest',
  equipment: 'barbell',
  kind: 'weight_reps',
  notes: null,
  catalogSlug: null,
  archivedAt: null,
  createdAt: created,
  ...over,
});

function setup() {
  const prisma = {
    exercise: {
      findMany: vi.fn().mockResolvedValue([row()]),
      findFirst: vi.fn().mockResolvedValue(row()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(row(data))),
      createMany: vi.fn().mockResolvedValue({ count: 1 }),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new ExercisesService(prisma as never) };
}

describe('ExercisesService', () => {
  it('lists only the user’s exercises', async () => {
    const { prisma, service } = setup();
    const list = await service.list('u1');
    expect(list[0]).toMatchObject({ id: 'e1', archivedAt: null });
    expect(prisma.exercise.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
  });

  it('creates with defaults and refuses past the limit', async () => {
    const { prisma, service } = setup();
    await service.create('u1', { name: 'Curl', muscleGroup: 'arms' });
    expect(prisma.exercise.create.mock.calls[0][0].data).toMatchObject({
      userId: 'u1',
      equipment: 'other',
      kind: 'weight_reps',
      notes: null,
    });
    prisma.exercise.count.mockResolvedValue(MAX_EXERCISES_PER_USER);
    await expect(
      service.create('u1', { name: 'x', muscleGroup: 'arms' }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('adds starter exercises from the catalog, skipping ones already owned', async () => {
    const { prisma, service } = setup();
    prisma.exercise.findMany
      .mockResolvedValueOnce([{ catalogSlug: 'squat' }])
      .mockResolvedValueOnce([row({ catalogSlug: 'plank' })]);
    await service.addFromCatalog('u1', {
      items: [
        { slug: 'squat', name: 'Squat' },
        { slug: 'plank', name: 'Planche' },
        { slug: 'plank', name: 'Planche again' },
      ],
    });
    const { data } = prisma.exercise.createMany.mock.calls[0][0];
    expect(data).toHaveLength(1);
    expect(data[0]).toMatchObject({
      userId: 'u1',
      name: 'Planche',
      catalogSlug: 'plank',
      muscleGroup: 'core',
      kind: 'time',
    });
  });

  it('does nothing when every starter exercise is already there, and respects the limit', async () => {
    const { prisma, service } = setup();
    prisma.exercise.findMany.mockResolvedValueOnce([{ catalogSlug: 'squat' }]);
    await expect(
      service.addFromCatalog('u1', { items: [{ slug: 'squat', name: 'S' }] }),
    ).resolves.toEqual([]);
    expect(prisma.exercise.createMany).not.toHaveBeenCalled();

    prisma.exercise.findMany.mockResolvedValueOnce([]);
    prisma.exercise.count.mockResolvedValue(MAX_EXERCISES_PER_USER - 1);
    await expect(
      service.addFromCatalog('u1', {
        items: [
          { slug: 'squat', name: 'A' },
          { slug: 'plank', name: 'B' },
        ],
      }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('archives, restores and clears notes', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 'e1', { archived: true, notes: '' });
    let data = prisma.exercise.updateMany.mock.calls[0][0].data;
    expect(data.archivedAt).toBeInstanceOf(Date);
    expect(data.notes).toBeNull();
    expect(prisma.exercise.updateMany.mock.calls[0][0].where).toEqual({
      id: 'e1',
      userId: 'u1',
    });
    await service.update('u1', 'e1', { archived: false });
    data = prisma.exercise.updateMany.mock.calls[1][0].data;
    expect(data.archivedAt).toBeNull();
  });

  it('keeps the first archive time and hides other users’ exercises', async () => {
    const { prisma, service } = setup();
    const before = new Date('2026-12-10T00:00:00.000Z');
    prisma.exercise.findFirst.mockResolvedValue(row({ archivedAt: before }));
    await service.update('u1', 'e1', { archived: true });
    expect(prisma.exercise.updateMany.mock.calls[0][0].data.archivedAt).toBe(
      before,
    );
    prisma.exercise.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'nope', { name: 'x' }),
    ).rejects.toBeInstanceOf(NotFoundException);
  });
});

describe('catalog', () => {
  it('has unique slugs', () => {
    const slugs = EXERCISE_CATALOG.map((e) => e.slug);
    expect(new Set(slugs).size).toBe(slugs.length);
  });
});

describe('TrainingDataPurger', () => {
  it('registers itself, erases and exports', async () => {
    const registry = { register: vi.fn() };
    const exercises = {
      removeAllForUser: vi.fn().mockResolvedValue(undefined),
      exportAll: vi.fn().mockResolvedValue({ exercises: [] }),
    };
    const order: string[] = [];
    exercises.removeAllForUser.mockImplementation(async () => {
      order.push('exercises');
    });
    const templates = {
      removeAllForUser: vi.fn().mockImplementation(async () => {
        order.push('templates');
      }),
      exportAll: vi.fn().mockResolvedValue({ templates: [] }),
    };
    const sessions = {
      removeAllForUser: vi.fn().mockImplementation(async () => {
        order.push('sessions');
      }),
      exportAll: vi.fn().mockResolvedValue({ sessions: [] }),
    };
    const football = {
      removeAllForUser: vi.fn().mockImplementation(async () => {
        order.push('football');
      }),
      exportAll: vi.fn().mockResolvedValue({ footballEntries: [] }),
    };
    const body = {
      removeAllForUser: vi.fn().mockImplementation(async () => {
        order.push('body');
      }),
      exportAll: vi
        .fn()
        .mockResolvedValue({ bodyEntries: [], trainingGoals: {} }),
    };
    const purger = new TrainingDataPurger(
      registry as never,
      exercises as never,
      templates as never,
      sessions as never,
      football as never,
      body as never,
    );
    purger.onModuleInit();
    expect(registry.register).toHaveBeenCalledWith(purger);
    expect(purger.toolId).toBe('training');
    await purger.purge('u1');
    expect(order).toEqual([
      'body',
      'football',
      'sessions',
      'templates',
      'exercises',
    ]);
    await expect(purger.export('u1')).resolves.toEqual({
      exercises: [],
      templates: [],
      sessions: [],
      footballEntries: [],
      bodyEntries: [],
      trainingGoals: {},
    });
  });
});
