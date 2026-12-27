import { ConflictException, NotFoundException } from '@nestjs/common';
import {
  MAX_SESSION_EXERCISES,
  MAX_SETS_PER_EXERCISE,
  SESSIONS_LIST_LIMIT,
} from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { SessionsService, toSummary } from './sessions.service';

const started = new Date('2026-12-26T18:00:00.000Z');
const set = (over: Record<string, unknown> = {}) => ({
  id: 's1',
  position: 0,
  reps: 8,
  weightKg: 60,
  durationSeconds: null,
  distanceMeters: null,
  done: false,
  ...over,
});
const sessionRow = (over: Record<string, unknown> = {}) => ({
  id: 'w1',
  name: 'Leg day',
  notes: null,
  startedAt: started,
  endedAt: null,
  exercises: [{ id: 'se1', exerciseId: 'e1', position: 0, sets: [set()] }],
  ...over,
});

function setup() {
  const prisma = {
    workoutSession: {
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn().mockResolvedValue(sessionRow()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) =>
          Promise.resolve(sessionRow({ name: data.name, exercises: [] })),
        ),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    workoutTemplate: {
      findFirst: vi.fn().mockResolvedValue({
        id: 't1',
        name: 'Push day',
        items: [
          {
            exerciseId: 'e1',
            sets: 2,
            reps: 5,
            weightKg: 100,
            durationSeconds: null,
          },
          {
            exerciseId: 'e2',
            sets: 1,
            reps: null,
            weightKg: null,
            durationSeconds: 45,
          },
        ],
      }),
    },
    exercise: { count: vi.fn().mockResolvedValue(1) },
    sessionExercise: {
      create: vi.fn().mockResolvedValue({}),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    sessionSet: {
      create: vi.fn().mockResolvedValue({}),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new SessionsService(prisma as never) };
}

describe('toSummary', () => {
  it('counts only done sets and sums weight x reps', () => {
    const s = toSummary({
      id: 'w1',
      name: 'x',
      startedAt: started,
      endedAt: null,
      exercises: [
        {
          sets: [
            { done: true, reps: 5, weightKg: 100 },
            { done: true, reps: 10, weightKg: null },
            { done: false, reps: 5, weightKg: 200 },
          ],
        },
        { sets: [{ done: true, reps: 3, weightKg: 22.5 }] },
      ],
    });
    expect(s).toMatchObject({ exerciseCount: 2, doneSets: 3, volumeKg: 567.5 });
  });
});

describe('SessionsService', () => {
  it('lists newest first and says when the list was cut', async () => {
    const { prisma, service } = setup();
    prisma.workoutSession.findMany.mockResolvedValue(
      Array.from({ length: SESSIONS_LIST_LIMIT + 1 }, (_, i) => ({
        id: `w${i}`,
        name: 'x',
        startedAt: started,
        endedAt: started,
        exercises: [],
      })),
    );
    const res = await service.list('u1');
    expect(res.sessions).toHaveLength(SESSIONS_LIST_LIMIT);
    expect(res.truncated).toBe(true);
    expect(prisma.workoutSession.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
  });

  it('starts an empty workout', async () => {
    const { prisma, service } = setup();
    const s = await service.start('u1', { name: 'Evening run' });
    expect(s.name).toBe('Evening run');
    const data = prisma.workoutSession.create.mock.calls[0][0].data;
    expect(data.userId).toBe('u1');
    expect(data.exercises).toBeUndefined();
  });

  it('starts from a workout with its sets prefilled and not done', async () => {
    const { prisma, service } = setup();
    await service.start('u1', { templateId: 't1' });
    const data = prisma.workoutSession.create.mock.calls[0][0].data;
    expect(data.name).toBe('Push day');
    expect(data.exercises.create).toHaveLength(2);
    const first = data.exercises.create[0];
    expect(first).toMatchObject({
      userId: 'u1',
      exerciseId: 'e1',
      position: 0,
    });
    expect(first.sets.create).toHaveLength(2);
    expect(first.sets.create[0]).toMatchObject({
      userId: 'u1',
      position: 0,
      reps: 5,
      weightKg: 100,
      done: false,
    });
    expect(data.exercises.create[1].sets.create[0].durationSeconds).toBe(45);
  });

  it('refuses a second workout in progress and an unknown workout', async () => {
    const { prisma, service } = setup();
    prisma.workoutSession.count.mockResolvedValueOnce(1);
    await expect(service.start('u1', {})).rejects.toBeInstanceOf(
      ConflictException,
    );
    prisma.workoutTemplate.findFirst.mockResolvedValue(null);
    await expect(
      service.start('u1', { templateId: 'nope' }),
    ).rejects.toBeInstanceOf(NotFoundException);
  });

  it('finishes once and can put a workout back in progress', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 'w1', { finished: true, notes: '' });
    const data = prisma.workoutSession.updateMany.mock.calls[0][0].data;
    expect(data.endedAt).toBeInstanceOf(Date);
    expect(data.notes).toBeNull();
    await service.update('u1', 'w1', { finished: false });
    expect(
      prisma.workoutSession.updateMany.mock.calls[1][0].data.endedAt,
    ).toBeNull();
    const before = new Date('2026-12-26T19:00:00.000Z');
    prisma.workoutSession.findFirst.mockResolvedValue(
      sessionRow({ endedAt: before }),
    );
    await service.update('u1', 'w1', { finished: true });
    expect(prisma.workoutSession.updateMany.mock.calls[2][0].data.endedAt).toBe(
      before,
    );
  });

  it('adds only the user’s own exercises, up to the limit', async () => {
    const { prisma, service } = setup();
    await service.addExercise('u1', 'w1', { exerciseId: 'e9' });
    expect(prisma.sessionExercise.create.mock.calls[0][0].data).toEqual({
      userId: 'u1',
      sessionId: 'w1',
      exerciseId: 'e9',
      position: 1,
    });
    prisma.exercise.count.mockResolvedValue(0);
    await expect(
      service.addExercise('u1', 'w1', { exerciseId: 'x' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    prisma.workoutSession.findFirst.mockResolvedValue(
      sessionRow({
        exercises: Array.from({ length: MAX_SESSION_EXERCISES }, (_, i) => ({
          id: `se${i}`,
          exerciseId: 'e1',
          position: i,
          sets: [],
        })),
      }),
    );
    await expect(
      service.addExercise('u1', 'w1', { exerciseId: 'e1' }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('adds a set after the last one, with a cap', async () => {
    const { prisma, service } = setup();
    await service.addSet('u1', 'w1', 'se1', { reps: 10, done: true });
    expect(prisma.sessionSet.create.mock.calls[0][0].data).toMatchObject({
      userId: 'u1',
      sessionExerciseId: 'se1',
      position: 1,
      reps: 10,
      weightKg: null,
      done: true,
    });
    await expect(service.addSet('u1', 'w1', 'nope', {})).rejects.toBeInstanceOf(
      NotFoundException,
    );
    prisma.workoutSession.findFirst.mockResolvedValue(
      sessionRow({
        exercises: [
          {
            id: 'se1',
            exerciseId: 'e1',
            position: 0,
            sets: Array.from({ length: MAX_SETS_PER_EXERCISE }, (_, i) =>
              set({ id: `s${i}`, position: i }),
            ),
          },
        ],
      }),
    );
    await expect(service.addSet('u1', 'w1', 'se1', {})).rejects.toBeInstanceOf(
      ConflictException,
    );
  });

  it('updates and deletes a set only inside the user’s own workout', async () => {
    const { prisma, service } = setup();
    await service.updateSet('u1', 'w1', 's1', { done: true, reps: 9 });
    expect(prisma.sessionSet.updateMany.mock.calls[0][0]).toMatchObject({
      where: { id: 's1', userId: 'u1', sessionExercise: { sessionId: 'w1' } },
      data: { done: true, reps: 9 },
    });
    prisma.sessionSet.updateMany.mockResolvedValue({ count: 0 });
    prisma.sessionSet.deleteMany.mockResolvedValue({ count: 0 });
    await expect(
      service.updateSet('u1', 'w1', 'x', { done: true }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.removeSet('u1', 'w1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
    prisma.workoutSession.findFirst.mockResolvedValue(null);
    await expect(service.get('u1', 'other')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  it('deletes a workout', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 'w1');
    expect(prisma.workoutSession.deleteMany).toHaveBeenCalledWith({
      where: { id: 'w1', userId: 'u1' },
    });
  });
});
