import {
  BadRequestException,
  ConflictException,
  NotFoundException,
} from '@nestjs/common';
import { RecurringService } from './recurring.service';

const rule = (over = {}) => ({
  id: 'r1',
  userId: 'u1',
  type: 'expense' as const,
  amount: 50_000n,
  currency: 'MAD',
  accountId: 'a1',
  toAccountId: null as string | null,
  categoryId: 'k1' as string | null,
  note: 'Rent' as string | null,
  frequency: 'monthly' as const,
  interval: 1,
  startsOn: new Date('2026-09-01T00:00:00.000Z'),
  endsOn: null as Date | null,
  runCount: 0,
  nextRunOn: new Date('2026-09-01T00:00:00.000Z') as Date | null,
  paused: false,
  createdAt: new Date('2026-08-30T10:00:00.000Z'),
  ...over,
});

function setup() {
  const prisma = {
    recurringTransaction: {
      findMany: vi.fn().mockResolvedValue([]),
      findFirst: vi.fn(),
      create: vi.fn().mockImplementation(({ data }) => rule(data)),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
    },
    transaction: { createMany: vi.fn().mockResolvedValue({ count: 0 }) },
    $transaction: vi.fn(),
  };
  prisma.$transaction.mockImplementation((fn) => fn(prisma));
  const transactions = { checkRefs: vi.fn().mockResolvedValue('MAD') };
  return {
    prisma,
    transactions,
    service: new RecurringService(prisma as never, transactions as never),
  };
}

describe('RecurringService', () => {
  describe('create', () => {
    it('validates the references and stores the first run date', async () => {
      const { prisma, transactions, service } = setup();
      await service.create('u1', {
        type: 'expense',
        amount: '50000',
        accountId: 'a1',
        categoryId: 'k1',
        frequency: 'monthly',
        startsOn: '2026-12-05',
      });
      expect(transactions.checkRefs).toHaveBeenCalledWith('u1', {
        type: 'expense',
        accountId: 'a1',
        toAccountId: null,
        categoryId: 'k1',
      });
      const data = prisma.recurringTransaction.create.mock.calls[0][0].data;
      expect(data.userId).toBe('u1');
      expect(data.interval).toBe(1);
      expect(data.runCount).toBe(0);
      expect(data.nextRunOn).toEqual(new Date('2026-12-05T00:00:00.000Z'));
    });

    it('stores no category on a transfer', async () => {
      const { prisma, transactions, service } = setup();
      await service.create('u1', {
        type: 'transfer',
        amount: '1000',
        accountId: 'a1',
        toAccountId: 'a2',
        frequency: 'weekly',
        interval: 2,
        startsOn: '2026-12-05',
      });
      expect(transactions.checkRefs.mock.calls[0][1]).toEqual({
        type: 'transfer',
        accountId: 'a1',
        toAccountId: 'a2',
        categoryId: null,
      });
      expect(
        prisma.recurringTransaction.create.mock.calls[0][0].data.interval,
      ).toBe(2);
    });
  });

  describe('runDue', () => {
    it('creates every missed occurrence and advances the rule in one transaction', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([rule()]);
      const created = await service.runDue('u1', '2026-11-29');

      expect(created).toBe(3);
      expect(
        prisma.recurringTransaction.findMany.mock.calls[0][0].where,
      ).toEqual({
        userId: 'u1',
        paused: false,
        nextRunOn: { lte: new Date('2026-11-29T00:00:00.000Z') },
      });
      expect(prisma.recurringTransaction.updateMany.mock.calls[0][0]).toEqual({
        where: { id: 'r1', userId: 'u1', runCount: 0 },
        data: {
          runCount: 3,
          nextRunOn: new Date('2026-12-01T00:00:00.000Z'),
        },
      });
      const rows = prisma.transaction.createMany.mock.calls[0][0].data;
      expect(
        rows.map((r: { date: Date }) => r.date.toISOString().slice(0, 10)),
      ).toEqual(['2026-09-01', '2026-10-01', '2026-11-01']);
      expect(rows[0]).toMatchObject({
        userId: 'u1',
        type: 'expense',
        amount: 50_000n,
        currency: 'MAD',
        accountId: 'a1',
        categoryId: 'k1',
        note: 'Rent',
      });
    });

    it('creates nothing when another run already took these occurrences', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([rule()]);
      prisma.recurringTransaction.updateMany.mockResolvedValueOnce({
        count: 0,
      });
      expect(await service.runDue('u1', '2026-11-29')).toBe(0);
      expect(prisma.transaction.createMany).not.toHaveBeenCalled();
    });

    it('leaves a rule on hold while its account or category is archived', async () => {
      const { prisma, transactions, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([rule()]);
      transactions.checkRefs.mockRejectedValueOnce(
        new ConflictException('This account is archived'),
      );
      expect(await service.runDue('u1', '2026-11-29')).toBe(0);
      expect(prisma.$transaction).not.toHaveBeenCalled();
    });

    it('ends the series after the last occurrence', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([
        rule({ endsOn: new Date('2026-10-01T00:00:00.000Z') }),
      ]);
      await service.runDue('u1', '2026-11-29');
      expect(
        prisma.recurringTransaction.updateMany.mock.calls[0][0].data,
      ).toEqual({ runCount: 2, nextRunOn: null });
    });
  });

  describe('runAllDue', () => {
    it('keeps going when one rule fails', async () => {
      const { prisma, transactions, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([
        rule({ id: 'bad' }),
        rule({ id: 'good' }),
      ]);
      transactions.checkRefs
        .mockRejectedValueOnce(new Error('db down'))
        .mockResolvedValue('MAD');
      expect(await service.runAllDue('2026-09-01')).toBe(1);
    });
  });

  describe('update', () => {
    it('skips what was missed while paused when resuming', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findFirst.mockResolvedValue(
        rule({ paused: true, runCount: 1 }),
      );
      await service.update('u1', 'r1', { paused: false }, '2026-11-29');
      const data = prisma.recurringTransaction.updateMany.mock.calls[0][0].data;
      // Occurrences: Sep 1 (done), Oct 1, Nov 1, Dec 1 -> next is Dec 1, run count 3.
      expect(data.runCount).toBe(3);
      expect(data.nextRunOn).toEqual(new Date('2026-12-01T00:00:00.000Z'));
      expect(data.paused).toBe(false);
    });

    it('recomputes the next run when the end date changes', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findFirst.mockResolvedValue(
        rule({ runCount: 2, nextRunOn: new Date('2026-11-01T00:00:00.000Z') }),
      );
      await service.update('u1', 'r1', { endsOn: '2026-10-15' });
      expect(
        prisma.recurringTransaction.updateMany.mock.calls[0][0].data.nextRunOn,
      ).toBe(null);
    });

    it('is scoped to the user', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findFirst.mockResolvedValue(null);
      await expect(service.update('u1', 'x', {})).rejects.toBeInstanceOf(
        NotFoundException,
      );
      expect(
        prisma.recurringTransaction.findFirst.mock.calls[0][0].where,
      ).toEqual({ id: 'x', userId: 'u1' });
    });
  });

  it('removes only the rule, scoped to the user', async () => {
    const { prisma, service } = setup();
    await service.remove('u1', 'r1');
    expect(
      prisma.recurringTransaction.deleteMany.mock.calls[0][0].where,
    ).toEqual({ id: 'r1', userId: 'u1' });
    prisma.recurringTransaction.deleteMany.mockResolvedValueOnce({ count: 0 });
    await expect(service.remove('u1', 'x')).rejects.toBeInstanceOf(
      NotFoundException,
    );
  });

  it('erases every rule of a user for the data purge', async () => {
    const { prisma, service } = setup();
    await service.removeAllForUser('u1');
    expect(
      prisma.recurringTransaction.deleteMany.mock.calls[0][0].where,
    ).toEqual({ userId: 'u1' });
  });

  describe('list and update guards', () => {
    it('lists only the user’s rules, soonest first', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findMany.mockResolvedValue([rule()]);
      const res = await service.list('u1');
      expect(res.recurring).toHaveLength(1);
      expect(
        prisma.recurringTransaction.findMany.mock.calls[0][0].where,
      ).toEqual({
        userId: 'u1',
      });
    });

    it('refuses an end date before the start date', async () => {
      const { prisma, service } = setup();
      prisma.recurringTransaction.findFirst.mockResolvedValue(rule());
      await expect(
        service.update('u1', 'r1', { endsOn: '2026-08-01' }),
      ).rejects.toBeInstanceOf(BadRequestException);
      expect(prisma.recurringTransaction.updateMany).not.toHaveBeenCalled();
    });
  });
});
