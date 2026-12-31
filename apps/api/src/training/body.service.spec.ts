import { ConflictException, NotFoundException } from '@nestjs/common';
import { BODY_LIST_LIMIT, MAX_BODY_ENTRIES_PER_USER } from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { BodyService } from './body.service';

const created = new Date('2026-12-20T10:00:00.000Z');
const row = (over: Record<string, unknown> = {}) => ({
  id: 'b1',
  date: new Date('2026-12-24T00:00:00.000Z'),
  weightKg: 78.4,
  bodyFatPct: null,
  waistCm: null,
  createdAt: created,
  ...over,
});

function setup(existing: unknown = null) {
  const prisma = {
    bodyEntry: {
      findMany: vi.fn().mockResolvedValue([row()]),
      findFirst: vi.fn().mockResolvedValue(existing),
      count: vi.fn().mockResolvedValue(0),
      upsert: vi.fn().mockImplementation(async ({ create }) => row(create)),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    trainingGoals: {
      findUnique: vi.fn().mockResolvedValue(null),
      upsert: vi.fn().mockImplementation(async ({ create }) => create),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
  };
  return { prisma, service: new BodyService(prisma as never) };
}

describe('BodyService goals', () => {
  it('returns all nulls before any goal is set', async () => {
    const { service } = setup();
    await expect(service.getGoals('u1')).resolves.toEqual({
      workoutsPerWeek: null,
      footballPerWeek: null,
      targetWeightKg: null,
    });
  });

  it('upserts goals for the user', async () => {
    const { service, prisma } = setup();
    const out = await service.saveGoals('u1', {
      workoutsPerWeek: 3,
      footballPerWeek: null,
      targetWeightKg: 75,
    });
    expect(out).toEqual({
      workoutsPerWeek: 3,
      footballPerWeek: null,
      targetWeightKg: 75,
    });
    expect(prisma.trainingGoals.upsert).toHaveBeenCalledWith(
      expect.objectContaining({ where: { userId: 'u1' } }),
    );
  });
});

describe('BodyService entries', () => {
  it('lists newest first and flags truncation', async () => {
    const { service, prisma } = setup();
    prisma.bodyEntry.findMany.mockResolvedValue(
      Array.from({ length: BODY_LIST_LIMIT + 1 }, (_, i) =>
        row({ id: `b${i}` }),
      ),
    );
    const res = await service.list('u1');
    expect(res.entries).toHaveLength(BODY_LIST_LIMIT);
    expect(res.truncated).toBe(true);
    expect(res.entries[0]).toMatchObject({
      date: '2026-12-24',
      weightKg: 78.4,
    });
  });

  it('saves one entry per day with an upsert on user and date', async () => {
    const { service, prisma } = setup();
    const out = await service.save('u1', {
      date: '2026-12-24',
      weightKg: 78.4,
      waistCm: 82,
    });
    expect(out).toMatchObject({
      date: '2026-12-24',
      weightKg: 78.4,
      waistCm: 82,
      bodyFatPct: null,
    });
    const call = prisma.bodyEntry.upsert.mock.calls[0]![0];
    expect(call.where).toEqual({
      userId_date: { userId: 'u1', date: new Date('2026-12-24T00:00:00.000Z') },
    });
  });

  it('refuses a new day past the limit but lets an existing day be replaced', async () => {
    const full = setup();
    full.prisma.bodyEntry.count.mockResolvedValue(MAX_BODY_ENTRIES_PER_USER);
    await expect(
      full.service.save('u1', { date: '2026-12-24', weightKg: 80 }),
    ).rejects.toBeInstanceOf(ConflictException);

    const replace = setup({ id: 'b1' });
    replace.prisma.bodyEntry.count.mockResolvedValue(MAX_BODY_ENTRIES_PER_USER);
    await expect(
      replace.service.save('u1', { date: '2026-12-24', weightKg: 80 }),
    ).resolves.toBeDefined();
  });

  it('deletes only the caller’s entry and 404s otherwise', async () => {
    const { service, prisma } = setup({ id: 'b1' });
    await service.remove('u1', 'b1');
    expect(prisma.bodyEntry.deleteMany).toHaveBeenCalledWith({
      where: { id: 'b1', userId: 'u1' },
    });
    const none = setup(null);
    await expect(none.service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  it('purges entries and goals, and exports both', async () => {
    const { service, prisma } = setup();
    await service.removeAllForUser('u1');
    expect(prisma.bodyEntry.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
    expect(prisma.trainingGoals.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
    const exp = await service.exportAll('u1');
    expect(exp.bodyEntries).toHaveLength(1);
    expect(exp.trainingGoals.targetWeightKg).toBeNull();
  });
});
