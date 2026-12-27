import {
  BadRequestException,
  ConflictException,
  NotFoundException,
} from '@nestjs/common';
import { MAX_HABITS_PER_USER, habitStats } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { HabitsService } from './habits.service';

const created = new Date('2026-12-01T00:00:00.000Z');
const habit = (over: Record<string, unknown> = {}) => ({
  id: 'h1',
  name: 'Read',
  color: 'green',
  days: [0, 1, 2, 3, 4, 5, 6],
  createdAt: created,
  ...over,
});
const day = (d: string) => new Date(`${d}T00:00:00.000Z`);

function setup() {
  const prisma = {
    habit: {
      findMany: vi.fn().mockResolvedValue([habit()]),
      findFirst: vi.fn().mockResolvedValue(habit()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(habit(data))),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    habitCheckin: {
      findMany: vi.fn().mockResolvedValue([]),
      createMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new HabitsService(prisma as never) };
}

describe('habitStats', () => {
  // 2026-12-26 is a Saturday.
  const all = [0, 1, 2, 3, 4, 5, 6];
  it('counts consecutive days up to today', () => {
    const s = habitStats(
      all,
      ['2026-12-24', '2026-12-25', '2026-12-26'],
      '2026-12-26',
    );
    expect(s).toEqual({ streak: 3, bestStreak: 3, doneToday: true });
  });

  it('keeps the streak while today is still open', () => {
    const s = habitStats(all, ['2026-12-24', '2026-12-25'], '2026-12-26');
    expect(s).toEqual({ streak: 2, bestStreak: 2, doneToday: false });
  });

  it('resets after a missed scheduled day and remembers the best run', () => {
    const s = habitStats(
      all,
      ['2026-12-10', '2026-12-11', '2026-12-12', '2026-12-25'],
      '2026-12-26',
    );
    expect(s).toEqual({ streak: 1, bestStreak: 3, doneToday: false });
    expect(habitStats(all, ['2026-12-20'], '2026-12-26').streak).toBe(0);
  });

  it('skips days off without breaking the run', () => {
    // Monday to Friday only: Friday the 25th, then Thursday the 24th ... weekend in between.
    const weekdays = [1, 2, 3, 4, 5];
    const s = habitStats(
      weekdays,
      ['2026-12-21', '2026-12-22', '2026-12-23', '2026-12-24', '2026-12-25'],
      '2026-12-28', // Monday, still open
    );
    expect(s.streak).toBe(5);
    // Missing Friday breaks it even though the weekend follows.
    expect(
      habitStats(weekdays, ['2026-12-23', '2026-12-24'], '2026-12-28').streak,
    ).toBe(0);
  });

  it('has no streak without check-ins', () => {
    expect(habitStats(all, [], '2026-12-26')).toEqual({
      streak: 0,
      bestStreak: 0,
      doneToday: false,
    });
  });
});

describe('HabitsService', () => {
  it('lists habits with their streak and recent days', async () => {
    const { prisma, service } = setup();
    prisma.habitCheckin.findMany.mockResolvedValue([
      { habitId: 'h1', day: day('2026-12-25') },
      { habitId: 'h1', day: day('2026-12-26') },
      { habitId: 'other', day: day('2026-12-26') },
    ]);
    const [h] = await service.list('u1', '2026-12-26');
    expect(h).toMatchObject({
      id: 'h1',
      streak: 2,
      doneToday: true,
      recentDone: ['2026-12-25', '2026-12-26'],
    });
    expect(prisma.habit.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
    expect(prisma.habitCheckin.findMany.mock.calls[0][0].where.userId).toBe(
      'u1',
    );
  });

  it('returns nothing without querying check-ins when there are no habits', async () => {
    const { prisma, service } = setup();
    prisma.habit.findMany.mockResolvedValue([]);
    await expect(service.list('u1', '2026-12-26')).resolves.toEqual([]);
    expect(prisma.habitCheckin.findMany).not.toHaveBeenCalled();
  });

  it('creates with defaults and refuses past the limit', async () => {
    const { prisma, service } = setup();
    const h = await service.create('u1', { name: 'Read' });
    expect(h).toMatchObject({ color: 'green', days: [0, 1, 2, 3, 4, 5, 6] });
    prisma.habit.count.mockResolvedValue(MAX_HABITS_PER_USER);
    await expect(service.create('u1', { name: 'x' })).rejects.toBeInstanceOf(
      ConflictException,
    );
  });

  it('only touches the owner’s habits', async () => {
    const { prisma, service } = setup();
    prisma.habit.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'h1', { name: 'x' }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.remove('u1', 'h1')).rejects.toBeInstanceOf(
      NotFoundException,
    );
    await expect(
      service.checkin('u1', 'h1', { day: '2026-12-26', done: true }),
    ).rejects.toBeInstanceOf(NotFoundException);
  });

  it('checks a day in and out, once per day', async () => {
    const { prisma, service } = setup();
    const now = new Date('2026-12-26T10:00:00.000Z');
    await service.checkin('u1', 'h1', { day: '2026-12-26', done: true }, now);
    expect(prisma.habitCheckin.createMany.mock.calls[0][0]).toMatchObject({
      data: [{ habitId: 'h1', userId: 'u1', day: day('2026-12-26') }],
      skipDuplicates: true,
    });
    await service.checkin('u1', 'h1', { day: '2026-12-25', done: false }, now);
    expect(prisma.habitCheckin.deleteMany.mock.calls[0][0].where).toEqual({
      habitId: 'h1',
      userId: 'u1',
      day: day('2026-12-25'),
    });
  });

  it('refuses days in the future or too far back', async () => {
    const { service } = setup();
    const now = new Date('2026-12-26T10:00:00.000Z');
    await expect(
      service.checkin('u1', 'h1', { day: '2026-12-28', done: true }, now),
    ).rejects.toBeInstanceOf(BadRequestException);
    await expect(
      service.checkin('u1', 'h1', { day: '2026-10-01', done: true }, now),
    ).rejects.toBeInstanceOf(BadRequestException);
  });
});
