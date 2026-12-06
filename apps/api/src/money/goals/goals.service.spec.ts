import { ConflictException, NotFoundException } from '@nestjs/common';
import { GoalsService } from './goals.service';

const goal = (over = {}) => ({
  id: 'g1',
  userId: 'u1',
  name: 'Laptop',
  icon: 'laptop',
  color: 'blue',
  currency: 'MAD',
  targetAmount: 1_000_000n,
  deadline: null as Date | null,
  archivedAt: null as Date | null,
  createdAt: new Date('2026-11-01T00:00:00.000Z'),
  ...over,
});
const contribution = (over = {}) => ({
  id: 'c1',
  userId: 'u1',
  goalId: 'g1',
  kind: 'deposit' as const,
  amount: 50_000n,
  date: new Date('2026-11-10T00:00:00.000Z'),
  note: null as string | null,
  createdAt: new Date('2026-11-10T10:00:00.000Z'),
  ...over,
});

function setup() {
  const prisma = {
    goal: {
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn().mockResolvedValue(goal()),
      count: vi.fn().mockResolvedValue(0),
      create: vi.fn().mockImplementation(({ data }) => goal(data)),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    goalContribution: {
      groupBy: vi.fn().mockResolvedValue([]),
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn(),
      create: vi.fn().mockImplementation(({ data }) => contribution(data)),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    $transaction: vi.fn(),
  };
  prisma.$transaction.mockImplementation((fn) => fn(prisma));
  const users = { findById: vi.fn().mockResolvedValue({ currency: 'EUR' }) };
  return {
    prisma,
    users,
    service: new GoalsService(prisma as never, users as never),
  };
}

const sums = (deposit: bigint, withdrawal = 0n) => [
  { goalId: 'g1', kind: 'deposit', _sum: { amount: deposit } },
  { goalId: 'g1', kind: 'withdrawal', _sum: { amount: withdrawal } },
];

describe('GoalsService', () => {
  it("lists the user's goals with what is saved, hiding archived ones by default", async () => {
    const { prisma, service } = setup();
    prisma.goal.findMany.mockResolvedValue([goal()]);
    prisma.goalContribution.groupBy.mockResolvedValue(sums(70_000n, 20_000n));
    const [first] = await service.list('u1', false);
    expect(first.saved).toBe('50000');
    expect(first.targetAmount).toBe('1000000');
    expect(prisma.goal.findMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      archivedAt: null,
    });
    expect(prisma.goalContribution.groupBy.mock.calls[0][0].where).toEqual({
      userId: 'u1',
      goalId: { in: ['g1'] },
    });
  });

  it('skips the sum query when there are no goals', async () => {
    const { prisma, service } = setup();
    await service.list('u1', true);
    expect(prisma.goalContribution.groupBy).not.toHaveBeenCalled();
  });

  describe('create', () => {
    it("defaults the currency to the user's", async () => {
      const { prisma, service } = setup();
      await service.create('u1', { name: 'Trip', targetAmount: '500000' });
      const data = prisma.goal.create.mock.calls[0][0].data;
      expect(data).toMatchObject({
        userId: 'u1',
        currency: 'EUR',
        targetAmount: 500_000n,
        deadline: null,
      });
    });

    it('stops at the limit', async () => {
      const { prisma, service } = setup();
      prisma.goal.count.mockResolvedValue(50);
      await expect(
        service.create('u1', { name: 'x', targetAmount: '1' }),
      ).rejects.toBeInstanceOf(ConflictException);
      expect(prisma.goal.create).not.toHaveBeenCalled();
    });
  });

  describe('update', () => {
    it('archives and restores', async () => {
      const { prisma, service } = setup();
      await service.update('u1', 'g1', { archived: true });
      expect(
        prisma.goal.updateMany.mock.calls[0][0].data.archivedAt,
      ).toBeInstanceOf(Date);
      await service.update('u1', 'g1', { archived: false });
      expect(
        prisma.goal.updateMany.mock.calls[1][0].data.archivedAt,
      ).toBeNull();
    });

    it('clears the deadline with null and is scoped to the user', async () => {
      const { prisma, service } = setup();
      await service.update('u1', 'g1', { deadline: null });
      expect(prisma.goal.updateMany.mock.calls[0][0]).toMatchObject({
        where: { id: 'g1', userId: 'u1' },
        data: { deadline: null },
      });
      prisma.goal.findFirst.mockResolvedValueOnce(null);
      await expect(service.update('u1', 'x', {})).rejects.toBeInstanceOf(
        NotFoundException,
      );
    });
  });

  it('deletes a goal scoped to the user', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 'g1');
    expect(prisma.goal.deleteMany.mock.calls[0][0].where).toEqual({
      id: 'g1',
      userId: 'u1',
    });
    prisma.goal.deleteMany.mockResolvedValueOnce({ count: 0 });
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  describe('addContribution', () => {
    const deposit = {
      kind: 'deposit' as const,
      amount: '25000',
      date: '2026-11-30',
    };

    it('records a deposit', async () => {
      const { prisma, service } = setup();
      const result = await service.addContribution('u1', 'g1', deposit);
      expect(result.amount).toBe('25000');
      expect(
        prisma.goalContribution.create.mock.calls[0][0].data,
      ).toMatchObject({
        userId: 'u1',
        goalId: 'g1',
        kind: 'deposit',
        amount: 25_000n,
      });
      expect(prisma.goalContribution.groupBy).not.toHaveBeenCalled();
    });

    it('lets a withdrawal take out what is saved, but not more', async () => {
      const { prisma, service } = setup();
      prisma.goalContribution.groupBy.mockResolvedValue(sums(50_000n, 10_000n));
      await service.addContribution('u1', 'g1', {
        ...deposit,
        kind: 'withdrawal',
        amount: '40000',
      });
      expect(prisma.goalContribution.create).toHaveBeenCalledTimes(1);

      await expect(
        service.addContribution('u1', 'g1', {
          ...deposit,
          kind: 'withdrawal',
          amount: '40001',
        }),
      ).rejects.toBeInstanceOf(ConflictException);
      expect(prisma.goalContribution.create).toHaveBeenCalledTimes(1);
    });

    it('refuses an archived goal', async () => {
      const { prisma, service } = setup();
      prisma.goal.findFirst.mockResolvedValue(goal({ archivedAt: new Date() }));
      await expect(
        service.addContribution('u1', 'g1', deposit),
      ).rejects.toBeInstanceOf(ConflictException);
    });
  });

  describe('removeContribution', () => {
    it('removes a withdrawal freely', async () => {
      const { prisma, service } = setup();
      prisma.goalContribution.findFirst.mockResolvedValue(
        contribution({ kind: 'withdrawal' }),
      );
      await service.removeContribution('u1', 'g1', 'c1');
      expect(prisma.goalContribution.deleteMany.mock.calls[0][0].where).toEqual(
        { id: 'c1', goalId: 'g1', userId: 'u1' },
      );
    });

    it("won't remove a deposit that a withdrawal depends on", async () => {
      const { prisma, service } = setup();
      prisma.goalContribution.findFirst.mockResolvedValue(
        contribution({ amount: 50_000n }),
      );
      prisma.goalContribution.groupBy.mockResolvedValue(sums(50_000n, 30_000n));
      await expect(
        service.removeContribution('u1', 'g1', 'c1'),
      ).rejects.toBeInstanceOf(ConflictException);
      expect(prisma.goalContribution.deleteMany).not.toHaveBeenCalled();
    });

    it("is a 404 for someone else's contribution", async () => {
      const { prisma, service } = setup();
      prisma.goalContribution.findFirst.mockResolvedValue(null);
      await expect(
        service.removeContribution('u1', 'g1', 'x'),
      ).rejects.toBeInstanceOf(NotFoundException);
      expect(prisma.goalContribution.findFirst.mock.calls[0][0].where).toEqual({
        id: 'x',
        goalId: 'g1',
        userId: 'u1',
      });
    });
  });

  it('erases contributions before goals for the data purge', async () => {
    const { prisma, service } = setup();
    const order: string[] = [];
    prisma.goalContribution.deleteMany.mockImplementation(() => {
      order.push('contributions');
      return Promise.resolve({ count: 0 });
    });
    prisma.goal.deleteMany.mockImplementation(() => {
      order.push('goals');
      return Promise.resolve({ count: 0 });
    });
    await service.removeAllForUser('u1');
    expect(order).toEqual(['contributions', 'goals']);
  });

  describe('contributions', () => {
    it('lists the history of an owned goal, newest first', async () => {
      const { prisma, service } = setup();
      prisma.goalContribution.findMany.mockResolvedValue([contribution()]);
      const res = await service.contributions('u1', 'g1');
      expect(res).toHaveLength(1);
      expect(prisma.goalContribution.findMany.mock.calls[0][0].where).toEqual({
        userId: 'u1',
        goalId: 'g1',
      });
    });

    it('404s for a goal that is not the user’s', async () => {
      const { prisma, service } = setup();
      prisma.goal.findFirst.mockResolvedValue(null);
      await expect(service.contributions('u1', 'g1')).rejects.toBeInstanceOf(
        NotFoundException,
      );
    });
  });
});
