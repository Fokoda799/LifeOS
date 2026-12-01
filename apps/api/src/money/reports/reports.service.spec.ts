import { ReportsService } from './reports.service';

function setup() {
  const prisma = { transaction: { groupBy: vi.fn().mockResolvedValue([]) } };
  return { prisma, service: new ReportsService(prisma as never) };
}

describe('ReportsService', () => {
  describe('monthly', () => {
    it("reads only the user's income and expenses inside the window", async () => {
      const { prisma, service } = setup();
      await service.monthly(
        'u1',
        { to: '2026-11', months: 3 },
        new Date('2026-12-15T00:00:00.000Z'),
      );
      expect(prisma.transaction.groupBy.mock.calls[0][0].where).toEqual({
        userId: 'u1',
        type: { in: ['income', 'expense'] },
        date: {
          gte: new Date('2026-09-01T00:00:00.000Z'),
          lt: new Date('2026-12-01T00:00:00.000Z'),
        },
      });
    });

    it('defaults to the current month and buckets what the database returns', async () => {
      const { prisma, service } = setup();
      prisma.transaction.groupBy.mockResolvedValue([
        {
          date: new Date('2026-11-05T00:00:00.000Z'),
          currency: 'MAD',
          type: 'expense',
          _sum: { amount: 4_000n },
        },
      ]);
      const result = await service.monthly(
        'u1',
        { months: 2 },
        new Date('2026-11-30T10:00:00.000Z'),
      );
      expect(result.months).toEqual([
        {
          month: '2026-10',
          currency: 'MAD',
          income: '0',
          expense: '0',
          net: '0',
        },
        {
          month: '2026-11',
          currency: 'MAD',
          income: '0',
          expense: '4000',
          net: '-4000',
        },
      ]);
    });
  });

  describe('categories', () => {
    it('is scoped to the user and the chosen type, with the optional range', async () => {
      const { prisma, service } = setup();
      await service.categories('u1', {
        type: 'income',
        from: '2026-11-01',
        to: '2026-11-30',
      });
      expect(prisma.transaction.groupBy.mock.calls[0][0].where).toEqual({
        userId: 'u1',
        type: 'income',
        date: {
          gte: new Date('2026-11-01T00:00:00.000Z'),
          lte: new Date('2026-11-30T00:00:00.000Z'),
        },
      });
      await service.categories('u1', { type: 'expense' });
      expect(prisma.transaction.groupBy.mock.calls[1][0].where).toEqual({
        userId: 'u1',
        type: 'expense',
      });
    });

    it('returns the largest first per currency, keeping uncategorized', async () => {
      const { prisma, service } = setup();
      prisma.transaction.groupBy.mockResolvedValue([
        { categoryId: 'a', currency: 'MAD', _sum: { amount: 100n } },
        { categoryId: null, currency: 'MAD', _sum: { amount: 300n } },
      ]);
      const result = await service.categories('u1', { type: 'expense' });
      expect(result.items).toEqual([
        { categoryId: null, currency: 'MAD', total: '300' },
        { categoryId: 'a', currency: 'MAD', total: '100' },
      ]);
    });
  });
});
