import { ConflictException, NotFoundException } from '@nestjs/common';
import {
  FOOTBALL_LIST_LIMIT,
  MAX_FOOTBALL_ENTRIES_PER_USER,
  footballWeeks,
  weekStart,
} from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { FootballService } from './football.service';

const created = new Date('2026-12-20T10:00:00.000Z');
const row = (over: Record<string, unknown> = {}) => ({
  id: 'f1',
  date: new Date('2026-12-24T00:00:00.000Z'),
  kind: 'team_training',
  durationMinutes: 90,
  intensity: 7,
  distanceKm: 8.5,
  notes: null,
  createdAt: created,
  ...over,
});

function setup() {
  const prisma = {
    footballEntry: {
      findMany: vi.fn().mockResolvedValue([row()]),
      findFirst: vi.fn().mockResolvedValue(row()),
      count: vi.fn().mockResolvedValue(0),
      create: vi
        .fn()
        .mockImplementation(({ data }) => Promise.resolve(row(data))),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new FootballService(prisma as never) };
}

describe('FootballService', () => {
  it('lists with the load worked out, and says when cut', async () => {
    const { prisma, service } = setup();
    let res = await service.list('u1');
    expect(res.entries[0]).toMatchObject({
      date: '2026-12-24',
      load: 630,
    });
    expect(res.truncated).toBe(false);
    expect(prisma.footballEntry.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
    prisma.footballEntry.findMany.mockResolvedValue(
      Array.from({ length: FOOTBALL_LIST_LIMIT + 1 }, (_, i) =>
        row({ id: `f${i}` }),
      ),
    );
    res = await service.list('u1');
    expect(res.entries).toHaveLength(FOOTBALL_LIST_LIMIT);
    expect(res.truncated).toBe(true);
  });

  it('creates an entry and refuses past the limit', async () => {
    const { prisma, service } = setup();
    const e = await service.create('u1', {
      date: '2026-12-26',
      kind: 'match',
      durationMinutes: 60,
      intensity: 9,
    });
    expect(e).toMatchObject({ kind: 'match', load: 540, distanceKm: null });
    expect(prisma.footballEntry.create.mock.calls[0][0].data.userId).toBe('u1');
    prisma.footballEntry.count.mockResolvedValue(MAX_FOOTBALL_ENTRIES_PER_USER);
    await expect(
      service.create('u1', {
        date: '2026-12-26',
        kind: 'solo',
        durationMinutes: 30,
        intensity: 3,
      }),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('updates, clears notes and hides other users’ entries', async () => {
    const { prisma, service } = setup();
    await service.update('u1', 'f1', {
      date: '2026-12-25',
      notes: '',
      distanceKm: null,
    });
    expect(prisma.footballEntry.updateMany.mock.calls[0][0]).toMatchObject({
      where: { id: 'f1', userId: 'u1' },
      data: { notes: null, distanceKm: null },
    });
    prisma.footballEntry.findFirst.mockResolvedValue(null);
    await expect(
      service.update('u1', 'x', { intensity: 5 }),
    ).rejects.toBeInstanceOf(NotFoundException);
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });
});

describe('weekStart and footballWeeks', () => {
  it('weeks run Monday to Sunday', () => {
    expect(weekStart('2026-12-28')).toBe('2026-12-28'); // Monday
    expect(weekStart('2026-12-27')).toBe('2026-12-21'); // Sunday
    expect(weekStart('2026-12-24')).toBe('2026-12-21'); // Thursday
  });

  it('sums each week and includes empty ones, oldest first', () => {
    const weeks = footballWeeks(
      [
        { date: '2026-12-22', durationMinutes: 90, load: 630, distanceKm: 8.5 },
        {
          date: '2026-12-26',
          durationMinutes: 60,
          load: 540,
          distanceKm: null,
        },
        { date: '2026-12-10', durationMinutes: 45, load: 90, distanceKm: 4.2 },
        { date: '2025-01-01', durationMinutes: 99, load: 99, distanceKm: 9 },
      ],
      '2026-12-26',
      3,
    );
    expect(weeks.map((w) => w.weekStart)).toEqual([
      '2026-12-07',
      '2026-12-14',
      '2026-12-21',
    ]);
    expect(weeks[2]).toEqual({
      weekStart: '2026-12-21',
      sessions: 2,
      minutes: 150,
      load: 1170,
      distanceKm: 8.5,
    });
    expect(weeks[1].sessions).toBe(0);
    expect(weeks[0]).toMatchObject({ sessions: 1, distanceKm: 4.2 });
  });
});
