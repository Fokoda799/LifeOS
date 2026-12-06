import { ConflictException } from '@nestjs/common';
import { describe, expect, it, vi } from 'vitest';
import { BackupRegistry } from './backup-registry';
import type { RestoreContext } from './backup-section';
import { AccountsSection } from './sections/accounts.section';
import { BudgetsSection } from './sections/budgets.section';
import { CategoriesSection } from './sections/categories.section';
import { GoalsSection } from './sections/goals.section';
import { RatesSection } from './sections/rates.section';
import { RecurringSection } from './sections/recurring.section';
import { TransactionsSection } from './sections/transactions.section';

const reg = () => new BackupRegistry();
const ctx = (
  db: unknown,
  mode: 'merge' | 'replace' = 'merge',
): RestoreContext => ({
  db: db as never,
  userId: 'u1',
  mode,
  ids: new Map(),
});
const d = (iso: string) => new Date(`${iso}T00:00:00.000Z`);

describe('sections register themselves once', () => {
  it('adds each section to the registry on module init, in restore order', () => {
    const registry = reg();
    for (const S of [
      TransactionsSection,
      CategoriesSection,
      AccountsSection,
      RatesSection,
    ]) {
      new S(registry).onModuleInit();
    }
    expect(registry.sections().map((s) => s.key)).toEqual([
      'rates',
      'accounts',
      'categories',
      'transactions',
    ]);
  });
});

describe('CategoriesSection', () => {
  const existing = (extra: object[] = []) => [
    { id: 'd1', kind: 'expense', systemKey: 'groceries', name: null },
    ...extra,
  ];
  const dbWith = (rows: object[], total = rows.length) => ({
    category: {
      createMany: vi.fn().mockResolvedValue({ count: 0 }),
      findMany: vi.fn().mockResolvedValue(rows),
      updateMany: vi.fn().mockResolvedValue({ count: 1 }),
      create: vi.fn().mockResolvedValue({ id: 'new1' }),
      total,
    },
  });
  const def = {
    id: 'f1',
    kind: 'expense',
    systemKey: 'groceries',
    name: null,
    icon: 'cart',
    color: 'teal',
    archivedAt: null,
  };
  const custom = (over: object = {}) => ({
    id: 'f2',
    kind: 'expense',
    systemKey: null,
    name: 'Pets',
    icon: 'pet',
    color: 'pink',
    archivedAt: null,
    ...over,
  });

  it('maps defaults to your own copy and matches custom ones by kind and name', async () => {
    const db = dbWith(
      existing([{ id: 'c9', kind: 'expense', systemKey: null, name: 'pets' }]),
    );
    const c = ctx(db);
    const res = await new CategoriesSection(reg()).restore(c, [
      def,
      custom(),
      custom({ id: 'f3', name: 'Gifts' }),
    ]);
    expect(res).toMatchObject({ created: 1, skipped: 2, failed: 0 });
    const map = c.ids.get('categories')!;
    expect([map.get('f1'), map.get('f2'), map.get('f3')]).toEqual([
      'd1',
      'c9',
      'new1',
    ]);
    expect(db.category.updateMany).not.toHaveBeenCalled();
  });

  it('takes archived state of defaults from the file only when replacing', async () => {
    const db = dbWith(existing());
    await new CategoriesSection(reg()).restore(ctx(db, 'replace'), [
      { ...def, archivedAt: '2026-11-01T00:00:00.000Z' },
    ]);
    expect(db.category.updateMany.mock.calls[0][0]).toMatchObject({
      where: { id: 'd1', userId: 'u1' },
      data: { archivedAt: new Date('2026-11-01T00:00:00.000Z') },
    });
  });

  it('reports unknown defaults and unnamed custom categories', async () => {
    const db = dbWith(existing());
    const res = await new CategoriesSection(reg()).restore(ctx(db), [
      { ...def, id: 'x', systemKey: 'from_the_future' },
      custom({ name: null }),
    ]);
    expect(res).toMatchObject({ created: 0, failed: 2 });
  });

  it('stops, and so rolls back, when the category limit would be passed', async () => {
    const full = Array.from({ length: 100 }, (_, i) => ({
      id: `c${i}`,
      kind: 'income',
      systemKey: null,
      name: `n${i}`,
    }));
    await expect(
      new CategoriesSection(reg()).restore(ctx(dbWith(full)), [custom()]),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('exports and wipes only the user’s categories', async () => {
    const db = {
      category: {
        findMany: vi.fn().mockResolvedValue([
          {
            id: 'k',
            kind: 'income',
            systemKey: null,
            name: 'Gig',
            icon: 'tag',
            color: 'blue',
            archivedAt: d('2026-11-02'),
          },
        ]),
        deleteMany: vi.fn().mockResolvedValue({ count: 1 }),
      },
    };
    const s = new CategoriesSection(reg());
    expect(await s.export('u1', db as never)).toEqual([
      {
        id: 'k',
        kind: 'income',
        systemKey: null,
        name: 'Gig',
        icon: 'tag',
        color: 'blue',
        archivedAt: '2026-11-02T00:00:00.000Z',
      },
    ]);
    await s.wipe('u1', db as never);
    expect(db.category.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
  });
});

describe('GoalsSection', () => {
  const goalRow = (over: object = {}) => ({
    id: 'g1',
    name: 'Laptop',
    icon: 'laptop',
    color: 'blue',
    currency: 'MAD',
    targetAmount: '1000000',
    deadline: '2027-06-30',
    archivedAt: null,
    contributions: [
      { kind: 'deposit', amount: '50000', date: '2026-11-10', note: null },
      { kind: 'withdrawal', amount: '0', date: '2026-11-11', note: null },
    ],
    ...over,
  });
  const dbWith = (existing: object[] = []) => ({
    goal: {
      findMany: vi.fn().mockResolvedValue(existing),
      create: vi.fn().mockResolvedValue({ id: 'ng1' }),
      deleteMany: vi.fn(),
    },
    goalContribution: {
      createMany: vi.fn().mockResolvedValue({ count: 1 }),
      findMany: vi.fn(),
      deleteMany: vi.fn(),
    },
  });

  it('creates a goal with its valid contributions and reports the bad ones', async () => {
    const db = dbWith();
    const c = ctx(db);
    const res = await new GoalsSection(reg()).restore(c, [goalRow()]);
    expect(res).toMatchObject({ created: 1, skipped: 0, failed: 1 });
    expect(c.ids.get('goals')!.get('g1')).toBe('ng1');
    const data = db.goalContribution.createMany.mock.calls[0][0].data;
    expect(data).toEqual([
      {
        userId: 'u1',
        goalId: 'ng1',
        kind: 'deposit',
        amount: 50_000n,
        date: d('2026-11-10'),
        note: null,
      },
    ]);
  });

  it('keeps a goal you already have, with its own history', async () => {
    const db = dbWith([{ id: 'old', name: 'laptop', currency: 'MAD' }]);
    const res = await new GoalsSection(reg()).restore(ctx(db), [goalRow()]);
    expect(res).toMatchObject({ created: 0, skipped: 1 });
    expect(db.goal.create).not.toHaveBeenCalled();
    expect(db.goalContribution.createMany).not.toHaveBeenCalled();
  });

  it('stops at the goal limit', async () => {
    const many = Array.from({ length: 50 }, (_, i) => ({
      id: `x${i}`,
      name: `g${i}`,
      currency: 'MAD',
    }));
    await expect(
      new GoalsSection(reg()).restore(ctx(dbWith(many)), [goalRow()]),
    ).rejects.toBeInstanceOf(ConflictException);
  });

  it('exports goals with their contributions and wipes contributions first', async () => {
    const db = dbWith();
    db.goal.findMany.mockResolvedValue([
      {
        id: 'g1',
        name: 'Laptop',
        icon: 'laptop',
        color: 'blue',
        currency: 'MAD',
        targetAmount: 1_000_000n,
        deadline: d('2027-06-30'),
        archivedAt: null,
      },
    ]);
    db.goalContribution.findMany.mockResolvedValue([
      {
        goalId: 'g1',
        kind: 'deposit',
        amount: 50_000n,
        date: d('2026-11-10'),
        note: 'Salary',
      },
      {
        goalId: 'other',
        kind: 'deposit',
        amount: 1n,
        date: d('2026-11-10'),
        note: null,
      },
    ]);
    const s = new GoalsSection(reg());
    const out = (await s.export('u1', db as never)) as {
      contributions: unknown[];
      deadline: string;
    }[];
    expect(out).toHaveLength(1);
    expect(out[0].deadline).toBe('2027-06-30');
    expect(out[0].contributions).toEqual([
      { kind: 'deposit', amount: '50000', date: '2026-11-10', note: 'Salary' },
    ]);
    await s.wipe('u1', db as never);
    expect(
      db.goalContribution.deleteMany.mock.invocationCallOrder[0],
    ).toBeLessThan(db.goal.deleteMany.mock.invocationCallOrder[0]);
  });
});

describe('RatesSection', () => {
  it('exports readable rates and wipes the user’s', async () => {
    const db = {
      exchangeRate: {
        findMany: vi
          .fn()
          .mockResolvedValue([
            { base: 'MAD', currency: 'EUR', rate: 10_800_000_000n },
          ]),
        deleteMany: vi.fn(),
        createMany: vi.fn().mockResolvedValue({ count: 1 }),
      },
    };
    const s = new RatesSection(reg());
    expect(await s.export('u1', db as never)).toEqual([
      { base: 'MAD', currency: 'EUR', rate: '10.8' },
    ]);
    await s.wipe('u1', db as never);
    expect(db.exchangeRate.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
  });

  it('restores scaled rates, skips ones you have and drops base-to-base and bad rows', async () => {
    const db = {
      exchangeRate: { createMany: vi.fn().mockResolvedValue({ count: 1 }) },
    };
    const res = await new RatesSection(reg()).restore(ctx(db), [
      { base: 'MAD', currency: 'EUR', rate: '10.8' },
      { base: 'MAD', currency: 'USD', rate: '9.9' },
      { base: 'MAD', currency: 'MAD', rate: '1' },
      { base: 'MAD', currency: 'GBP', rate: '0' },
    ]);
    expect(res).toMatchObject({ created: 1, skipped: 1, failed: 1 });
    expect(db.exchangeRate.createMany.mock.calls[0][0]).toMatchObject({
      skipDuplicates: true,
      data: [
        { userId: 'u1', base: 'MAD', currency: 'EUR', rate: 10_800_000_000n },
        { userId: 'u1', base: 'MAD', currency: 'USD', rate: 9_900_000_000n },
      ],
    });
  });
});

describe('RecurringSection', () => {
  const base = {
    type: 'expense',
    amount: '50000',
    currency: 'MAD',
    accountId: 'a1',
    toAccountId: null,
    categoryId: 'c1',
    note: 'Rent',
    frequency: 'monthly',
    interval: 1,
    startsOn: '2026-09-01',
    endsOn: null,
    runCount: 3,
    nextRunOn: '2026-12-01',
    paused: false,
  };
  const withIds = (db: unknown) => {
    const c = ctx(db);
    c.ids.set(
      'accounts',
      new Map([
        ['a1', 'x1'],
        ['a2', 'x2'],
      ]),
    );
    c.ids.set('categories', new Map([['c1', 'y1']]));
    return c;
  };
  const dbWith = (existing: object[] = []) => ({
    recurringTransaction: {
      findMany: vi.fn().mockResolvedValue(existing),
      createMany: vi.fn().mockResolvedValue({ count: 1 }),
      deleteMany: vi.fn(),
    },
  });

  it('remaps references, keeps the schedule state and skips rules you already have', async () => {
    const db = dbWith([
      {
        type: 'expense',
        accountId: 'x1',
        toAccountId: null,
        categoryId: 'y1',
        amount: 70_000n,
        frequency: 'monthly',
        interval: 1,
        startsOn: d('2026-09-01'),
        note: 'Gym',
      },
    ]);
    const res = await new RecurringSection(reg()).restore(withIds(db), [
      base,
      { ...base, amount: '70000', note: 'Gym' },
      { ...base, note: 'Rent' }, // same as the first one in the file
    ]);
    expect(res).toMatchObject({ created: 1, skipped: 2, failed: 0 });
    expect(
      db.recurringTransaction.createMany.mock.calls[0][0].data[0],
    ).toMatchObject({
      userId: 'u1',
      accountId: 'x1',
      categoryId: 'y1',
      amount: 50_000n,
      runCount: 3,
      nextRunOn: d('2026-12-01'),
      startsOn: d('2026-09-01'),
      paused: false,
    });
  });

  it('restores transfers and rejects rules with missing accounts or categories', async () => {
    const db = dbWith();
    const res = await new RecurringSection(reg()).restore(withIds(db), [
      {
        ...base,
        type: 'transfer',
        toAccountId: 'a2',
        categoryId: null,
        note: 'Save',
      },
      {
        ...base,
        type: 'transfer',
        toAccountId: 'a1',
        categoryId: null,
        note: 'Same',
      },
      { ...base, accountId: 'nope', note: 'No account' },
      { ...base, categoryId: 'nope', note: 'No category' },
      { ...base, interval: 99, note: 'Bad interval' },
    ]);
    expect(res).toMatchObject({ created: 1, failed: 4 });
    expect(
      db.recurringTransaction.createMany.mock.calls[0][0].data[0],
    ).toMatchObject({
      type: 'transfer',
      toAccountId: 'x2',
      categoryId: null,
    });
  });

  it('exports dates as days and wipes only the user’s rules', async () => {
    const db = dbWith([
      {
        type: 'expense',
        amount: 50_000n,
        currency: 'MAD',
        accountId: 'a1',
        toAccountId: null,
        categoryId: 'c1',
        note: null,
        frequency: 'weekly',
        interval: 2,
        startsOn: d('2026-09-01'),
        endsOn: d('2027-01-01'),
        runCount: 2,
        nextRunOn: null,
        paused: true,
      },
    ]);
    const s = new RecurringSection(reg());
    expect(await s.export('u1', db as never)).toEqual([
      {
        type: 'expense',
        amount: '50000',
        currency: 'MAD',
        accountId: 'a1',
        toAccountId: null,
        categoryId: 'c1',
        note: null,
        frequency: 'weekly',
        interval: 2,
        startsOn: '2026-09-01',
        endsOn: '2027-01-01',
        runCount: 2,
        nextRunOn: null,
        paused: true,
      },
    ]);
    await s.wipe('u1', db as never);
    expect(db.recurringTransaction.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
  });
});

describe('exports of the other sections', () => {
  it('writes amounts as strings and dates as days', async () => {
    const db = {
      account: {
        findMany: vi.fn().mockResolvedValue([
          {
            id: 'a1',
            name: 'Cash',
            type: 'cash',
            currency: 'MAD',
            openingBalance: 500n,
            archivedAt: null,
          },
        ]),
        deleteMany: vi.fn(),
      },
      budget: {
        findMany: vi.fn().mockResolvedValue([
          {
            categoryId: null,
            currency: 'MAD',
            amount: 9_000n,
            startsOn: d('2026-11-01'),
          },
        ]),
        deleteMany: vi.fn(),
      },
      transaction: {
        findMany: vi.fn().mockResolvedValue([
          {
            type: 'income',
            amount: 1_000n,
            currency: 'MAD',
            accountId: 'a1',
            toAccountId: null,
            categoryId: 'c1',
            date: d('2026-11-05'),
            note: null,
          },
        ]),
        deleteMany: vi.fn(),
      },
    };
    expect(await new AccountsSection(reg()).export('u1', db as never)).toEqual([
      {
        id: 'a1',
        name: 'Cash',
        type: 'cash',
        currency: 'MAD',
        openingBalance: '500',
        archivedAt: null,
      },
    ]);
    expect(await new BudgetsSection(reg()).export('u1', db as never)).toEqual([
      {
        categoryId: null,
        currency: 'MAD',
        amount: '9000',
        startsOn: '2026-11',
      },
    ]);
    expect(
      await new TransactionsSection(reg()).export('u1', db as never),
    ).toEqual([
      {
        type: 'income',
        amount: '1000',
        currency: 'MAD',
        accountId: 'a1',
        toAccountId: null,
        categoryId: 'c1',
        date: '2026-11-05',
        note: null,
      },
    ]);
    for (const s of [
      new AccountsSection(reg()),
      new BudgetsSection(reg()),
      new TransactionsSection(reg()),
    ]) {
      await s.wipe('u1', db as never);
    }
    expect(db.account.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
    expect(db.budget.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
    expect(db.transaction.deleteMany).toHaveBeenCalledWith({
      where: { userId: 'u1' },
    });
  });
});
