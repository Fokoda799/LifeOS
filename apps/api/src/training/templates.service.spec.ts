import { ConflictException, NotFoundException } from '@nestjs/common';
import { MAX_TEMPLATES_PER_USER } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { TemplatesService } from './templates.service';

const created = new Date('2026-12-01T00:00:00.000Z');
const item = (over: Record<string, unknown> = {}) => ({
  id: 'i1',
  exerciseId: 'e1',
  position: 0,
  sets: 3,
  reps: 8,
  weightKg: 60,
  durationSeconds: null,
  ...over,
});
const row = (over: Record<string, unknown> = {}) => ({
  id: 't1',
  name: 'Push day',
  notes: null,
  createdAt: created,
  items: [item()],
  ...over,
});

function setup() {
  const prisma = {
    workoutTemplate: {
      findMany: vi.fn().mockResolvedValue([row()]),
      findFirst: vi.fn().mockResolvedValue(row()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) =>
          Promise.resolve(row({ ...data, items: [] })),
        ),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    workoutTemplateItem: {
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
      createMany: vi.fn().mockResolvedValue({ count: 2 }),
    },
    exercise: { count: vi.fn().mockResolvedValue(2) },
    $transaction: vi.fn().mockResolvedValue([]),
  };
  return { prisma, service: new TemplatesService(prisma as never) };
}

const two = [
  { exerciseId: 'e1', sets: 3, reps: 8, weightKg: 60 },
  {
    exerciseId: 'e2',
    sets: 2,
    reps: null,
    weightKg: null,
    durationSeconds: 45,
  },
];

describe('TemplatesService', () => {
  it('lists the user’s workouts with items in order', async () => {
    const { prisma, service } = setup();
    prisma.workoutTemplate.findMany.mockResolvedValue([
      row({
        items: [item({ id: 'b', position: 1 }), item({ id: 'a', position: 0 })],
      }),
    ]);
    const [t] = await service.list('u1');
    expect(t.items.map((i) => i.id)).toEqual(['a', 'b']);
    expect(prisma.workoutTemplate.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
  });

  it('creates with items numbered in order', async () => {
    const { prisma, service } = setup();
    await service.create('u1', { name: 'Push day', items: two });
    const data = prisma.workoutTemplate.create.mock.calls[0][0].data;
    expect(data.userId).toBe('u1');
    expect(data.items.create).toEqual([
      {
        exerciseId: 'e1',
        position: 0,
        sets: 3,
        reps: 8,
        weightKg: 60,
        durationSeconds: null,
      },
      {
        exerciseId: 'e2',
        position: 1,
        sets: 2,
        reps: null,
        weightKg: null,
        durationSeconds: 45,
      },
    ]);
  });

  it('refuses another user’s exercise and a full list', async () => {
    const { prisma, service } = setup();
    prisma.exercise.count.mockResolvedValue(1);
    await expect(
      service.create('u1', { name: 'x', items: two }),
    ).rejects.toBeInstanceOf(NotFoundException);
    prisma.exercise.count.mockResolvedValue(2);
    prisma.workoutTemplate.count.mockResolvedValue(MAX_TEMPLATES_PER_USER);
    await expect(
      service.create('u1', { name: 'x', items: two }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('replaces the items in one transaction, only for the owner', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { name: 'Pull day', items: two });
    expect(prisma.$transaction).toHaveBeenCalledTimes(1);
    expect(prisma.workoutTemplate.updateMany.mock.calls[0][0]).toMatchObject({
      where: { id: 't1', userId: 'u1' },
      data: { name: 'Pull day' },
    });
    expect(
      prisma.workoutTemplateItem.createMany.mock.calls[0][0].data,
    ).toHaveLength(2);
    expect(
      prisma.workoutTemplateItem.createMany.mock.calls[0][0].data[0].templateId,
    ).toBe('t1');
  });

  it('renames without touching items and clears notes', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 't1', { name: 'New', notes: '' });
    expect(prisma.$transaction).not.toHaveBeenCalled();
    expect(prisma.workoutTemplate.updateMany.mock.calls[0][0].data).toEqual({
      name: 'New',
      notes: null,
    });
  });

  it('hides other users’ workouts', async () => {
    const { prisma, service } = setup();
    prisma.workoutTemplate.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'x', { name: 'a' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  it('deletes', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 't1');
    expect(prisma.workoutTemplate.deleteMany).toHaveBeenCalledWith({
      where: { id: 't1', userId: 'u1' },
    });
  });
});
