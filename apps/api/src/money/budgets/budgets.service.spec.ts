import {
  BadRequestException,
  ConflictException,
  NotFoundException,
} from '@nestjs/common';
import { makeConverter } from '@lifeos/shared';
import { BudgetsService } from './budgets.service';
import { monthStart } from './budget-months';

const budgetRow = (over = {}) => ({
  id: 'b1',
  userId: 'u1',
  categoryId: 'k1' as string | null,
  scopeKey: 'k1',
  currency: 'MAD',
  amount: 100_000n,
  startsOn: monthStart('2026-01'),
  ...over,
});

function setup() {
  const prisma: Record<string, any> = {
    budget: {
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn(),
      deleteMany: vi.fn().mockResolvedValue({ count: 0 }),
      upsert: vi.fn().mockResolvedValue({}),
      create: vi.fn().mockResolvedValue({}),
    },
    category: {
      findFirst: vi
        .fn()
        .mockResolvedValue({ id: 'k1', kind: 'expense', archivedAt: null }),
    },
    transaction: { groupBy: vi.fn().mockResolvedValue([]) },
  };
  prisma.$transaction = vi.fn().mockImplementation((fn) => fn(prisma));
  const rates = {
    converter: vi.fn().mockResolvedValue(makeConverter('MAD', [])),
  };
  return {
    prisma,
    rates,
    service: new BudgetsService(prisma as never, rates as never),
  };
}

describe('BudgetsService', () => {
  describe('list', () => {
    it('is scoped to the user and skips the spending query when there is no budget', async () => {
      const { prisma, service } = setup();
      const result = await service.list('u1', '2026-11');
      expect(result).toEqual({ month: '2026-11', budgets: [] });
      expect(prisma.budget.findMany.mock.calls[0][0].where.userId).toBe('u1');
      expect(prisma.transaction.groupBy).not.toHaveBeenCalled();
    });

    it('sums only expenses of the month for the user', async () => {
      const { prisma, service } = setup();
      prisma.budget.findMany.mockResolvedValue([budgetRow()]);
      prisma.transaction.groupBy.mockResolvedValue([
        { categoryId: 'k1', currency: 'MAD', _sum: { amount: 25_000n } },
      ]);
      const { budgets } = await service.list('u1', '2026-11');
      expect(budgets[0]).toMatchObject({ spent: '25000', remaining: '75000' });
      const where = prisma.transaction.groupBy.mock.calls[0][0].where;
      expect(where.userId).toBe('u1');
      expect(where.type).toBe('expense');
      expect(where.date.gte).toEqual(monthStart('2026-11'));
      expect(where.date.lt).toEqual(monthStart('2026-12'));
    });

    it('puts the overall limit first', async () => {
      const { prisma, service } = setup();
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({ id: 'a' }),
        budgetRow({ id: 'z', categoryId: null, scopeKey: 'overall' }),
      ]);
      const { budgets } = await service.list('u1', '2026-11');
      expect(budgets.map((b) => b.id)).toEqual(['z', 'a']);
    });
  });

  describe('set', () => {
    const input = {
      categoryId: 'k1',
      currency: 'MAD',
      amount: '150000',
      from: '2026-11',
    };

    it('replaces anything planned later and upserts the month, in one transaction', async () => {
      const { prisma, service } = setup();
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({ amount: 150_000n, startsOn: monthStart('2026-11') }),
      ]);
      await service.set('u1', input);
      expect(prisma.$transaction).toHaveBeenCalledTimes(1);
      expect(prisma.budget.deleteMany.mock.calls[0][0].where).toEqual({
        userId: 'u1',
        scopeKey: 'k1',
        currency: 'MAD',
        startsOn: { gt: monthStart('2026-11') },
      });
      const upsert = prisma.budget.upsert.mock.calls[0][0];
      expect(upsert.update).toEqual({ amount: 150_000n });
      expect(upsert.create).toMatchObject({
        userId: 'u1',
        scopeKey: 'k1',
        amount: 150_000n,
      });
    });

    it('uses the overall key when there is no category', async () => {
      const { prisma, service } = setup();
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({
          categoryId: null,
          scopeKey: 'overall',
          startsOn: monthStart('2026-11'),
        }),
      ]);
      await service.set('u1', { ...input, categoryId: null });
      expect(prisma.category.findFirst).not.toHaveBeenCalled();
      expect(prisma.budget.upsert.mock.calls[0][0].create.scopeKey).toBe(
        'overall',
      );
    });

    it('looks the category up among the user’s own and rejects wrong ones', async () => {
      const { prisma, service } = setup();
      prisma.category.findFirst.mockResolvedValueOnce(null);
      await expect(service.set('u1', input)).rejects.toBeInstanceOf(
        NotFoundException,
      );
      expect(prisma.category.findFirst.mock.calls[0][0].where).toEqual({
        id: 'k1',
        userId: 'u1',
      });

      prisma.category.findFirst.mockResolvedValueOnce({
        id: 'k1',
        kind: 'income',
        archivedAt: null,
      });
      await expect(service.set('u1', input)).rejects.toBeInstanceOf(
        BadRequestException,
      );

      prisma.category.findFirst.mockResolvedValueOnce({
        id: 'k1',
        kind: 'expense',
        archivedAt: new Date(),
      });
      await expect(service.set('u1', input)).rejects.toBeInstanceOf(
        ConflictException,
      );
      expect(prisma.budget.upsert).not.toHaveBeenCalled();
    });
  });

  describe('remove', () => {
    it('404s for a budget that is not the user’s', async () => {
      const { prisma, service } = setup();
      prisma.budget.findFirst.mockResolvedValueOnce(null);
      await expect(service.remove('u1', 'x', '2026-11')).rejects.toBeInstanceOf(
        NotFoundException,
      );
      expect(prisma.budget.findFirst.mock.calls[0][0].where).toEqual({
        id: 'x',
        userId: 'u1',
      });
    });

    it('rejects a month before the budget starts', async () => {
      const { prisma, service } = setup();
      prisma.budget.findFirst.mockResolvedValueOnce(
        budgetRow({ startsOn: monthStart('2026-06') }),
      );
      await expect(
        service.remove('u1', 'b1', '2026-03'),
      ).rejects.toBeInstanceOf(BadRequestException);
    });

    it('marks the end with a zero row so earlier months keep their limit', async () => {
      const { prisma, service } = setup();
      prisma.budget.findFirst
        .mockResolvedValueOnce(budgetRow()) // the budget being removed
        .mockResolvedValueOnce(budgetRow({ amount: 100_000n })); // an earlier version
      await service.remove('u1', 'b1', '2026-11');
      expect(prisma.budget.deleteMany.mock.calls[0][0].where.startsOn).toEqual({
        gte: monthStart('2026-11'),
      });
      expect(prisma.budget.create.mock.calls[0][0].data).toMatchObject({
        userId: 'u1',
        scopeKey: 'k1',
        amount: 0n,
        startsOn: monthStart('2026-11'),
      });
    });

    it('needs no marker when nothing came before', async () => {
      const { prisma, service } = setup();
      prisma.budget.findFirst
        .mockResolvedValueOnce(budgetRow({ startsOn: monthStart('2026-11') }))
        .mockResolvedValueOnce(null);
      await service.remove('u1', 'b1', '2026-11');
      expect(prisma.budget.create).not.toHaveBeenCalled();
    });
  });

  it('records each month’s limit, spent and leftover, oldest first', async () => {
    const { prisma, service } = setup();
    prisma.budget.findMany.mockResolvedValue([
      budgetRow({ amount: 100_000n, startsOn: monthStart('2026-01') }),
      budgetRow({
        id: 'b2',
        amount: 200_000n,
        startsOn: monthStart('2026-11'),
      }),
    ]);
    prisma.transaction.groupBy.mockResolvedValue([
      { categoryId: 'k1', currency: 'MAD', _sum: { amount: 60_000n } },
    ]);
    const { months } = await service.history('u1', {
      month: '2026-11',
      months: 3,
    });
    expect(months.map((m) => m.month)).toEqual([
      '2026-09',
      '2026-10',
      '2026-11',
    ]);
    // The limit that applied then, not today's.
    expect(months[0]).toMatchObject({ limit: '100000', leftover: '40000' });
    expect(months[2]).toMatchObject({ limit: '200000', leftover: '140000' });
  });

  it('erases only the given user’s budgets for the data-deletion job', async () => {
    const { prisma, service } = setup();
    await service.removeAllForUser('u1');
    expect(prisma.budget.deleteMany.mock.calls[0][0].where).toEqual({
      userId: 'u1',
    });
  });
  describe('spending in other currencies', () => {
    it('counts converted spending toward a limit in the main currency', async () => {
      const { prisma, rates, service } = setup();
      rates.converter.mockResolvedValue(
        makeConverter('MAD', [{ currency: 'EUR', rate: '10.8' }]),
      );
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({ categoryId: null, scopeKey: 'overall', amount: 500000n }),
      ]);
      prisma.transaction.groupBy.mockResolvedValue([
        { categoryId: 'k1', currency: 'MAD', _sum: { amount: 10000n } },
        { categoryId: 'k1', currency: 'EUR', _sum: { amount: 5000n } },
        { categoryId: 'k2', currency: 'USD', _sum: { amount: 9999n } },
      ]);
      const { budgets } = await service.list('u1', '2026-11');
      // 100.00 MAD + 50.00 EUR * 10.8 = 640.00 MAD. USD has no rate, so it is left out.
      expect(budgets[0].spent).toBe('64000');
    });
  });

  describe('history', () => {
    it('shows limit and spending only for months a limit applied', async () => {
      const { prisma, service } = setup();
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({ startsOn: monthStart('2026-10') }),
      ]);
      prisma.transaction.groupBy.mockResolvedValue([
        { categoryId: 'k1', currency: 'MAD', _sum: { amount: 25_000n } },
      ]);
      const res = await service.history('u1', { month: '2026-11', months: 3 });
      expect(res.months.map((m) => m.month)).toEqual(['2026-10', '2026-11']);
      expect(res.months[0]).toMatchObject({ currency: 'MAD', spent: '25000' });
    });

    it('looks the rates up once for the whole history, not once per month', async () => {
      const { prisma, rates, service } = setup();
      prisma.budget.findMany.mockResolvedValue([
        budgetRow({ startsOn: monthStart('2026-01') }),
      ]);
      await service.history('u1', { month: '2026-11', months: 6 });
      expect(prisma.transaction.groupBy).toHaveBeenCalledTimes(6);
      expect(rates.converter).toHaveBeenCalledTimes(1);
    });

    it('skips the rates lookup when no budget exists', async () => {
      const { rates, service } = setup();
      await service.history('u1', { month: '2026-11', months: 6 });
      expect(rates.converter).not.toHaveBeenCalled();
    });
  });
});
