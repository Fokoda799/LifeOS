import { describe, expect, it, vi } from 'vitest';
import type { RestoreContext } from './backup-section';
import { AccountsSection } from './sections/accounts.section';
import { BudgetsSection } from './sections/budgets.section';
import { BackupRegistry } from './backup-registry';
import { TransactionsSection } from './sections/transactions.section';

const ctx = (
  db: unknown,
  mode: 'merge' | 'replace' = 'merge',
): RestoreContext => ({
  db: db as never,
  userId: 'u1',
  mode,
  ids: new Map(),
});
const reg = () => new BackupRegistry();

describe('AccountsSection', () => {
  it('matches by name and currency and creates the rest', async () => {
    const db = {
      account: {
        findMany: vi.fn(async () => [
          { id: 'db1', name: 'Cash', currency: 'MAD' },
        ]),
        create: vi.fn(async () => ({ id: 'db2' })),
      },
    };
    const c = ctx(db);
    const res = await new AccountsSection(reg()).restore(c, [
      {
        id: 'a',
        name: 'cash',
        type: 'cash',
        currency: 'MAD',
        openingBalance: '0',
      },
      {
        id: 'b',
        name: 'Bank',
        type: 'bank',
        currency: 'MAD',
        openingBalance: '5000',
      },
      {
        id: 'c',
        name: 'Cash',
        type: 'cash',
        currency: 'EUR',
        openingBalance: '0',
      },
      { id: 'd', name: '', type: 'cash', currency: 'MAD', openingBalance: '0' },
    ]);
    expect(res).toMatchObject({ created: 2, skipped: 1, failed: 1 });
    expect(c.ids.get('accounts')!.get('a')).toBe('db1');
    expect(c.ids.get('accounts')!.get('b')).toBe('db2');
    expect(db.account.create).toHaveBeenCalledTimes(2);
  });
});

describe('TransactionsSection', () => {
  const accounts = new Map([
    ['a1', 'x1'],
    ['a2', 'x2'],
  ]);
  const categories = new Map([['c1', 'y1']]);
  const withIds = (db: unknown, mode: 'merge' | 'replace' = 'merge') => {
    const c = ctx(db, mode);
    c.ids.set('accounts', accounts);
    c.ids.set('categories', categories);
    return c;
  };
  const row = (over: object = {}) => ({
    type: 'expense',
    amount: '1500',
    currency: 'MAD',
    accountId: 'a1',
    toAccountId: null,
    categoryId: 'c1',
    date: '2026-11-03',
    note: 'Lunch',
    ...over,
  });

  it('creates new rows with remapped ids and skips ones you already have', async () => {
    const db = {
      transaction: {
        findMany: vi.fn(async () => [
          {
            type: 'expense',
            accountId: 'x1',
            toAccountId: null,
            date: new Date('2026-11-03T00:00:00Z'),
            amount: 1500n,
            note: 'Lunch',
          },
        ]),
        createMany: vi.fn(async () => ({ count: 1 })),
      },
    };
    const res = await new TransactionsSection(reg()).restore(withIds(db), [
      row(),
      row({ amount: '900', note: null }),
    ]);
    expect(res).toMatchObject({ created: 1, skipped: 1, failed: 0 });
    const data = (
      db.transaction.createMany.mock.calls[0] as never as [
        { data: Record<string, unknown>[] },
      ]
    )[0].data;
    expect(data[0]).toMatchObject({
      userId: 'u1',
      accountId: 'x1',
      categoryId: 'y1',
      amount: 900n,
    });
  });

  it('does not look for duplicates when replacing', async () => {
    const db = {
      transaction: {
        findMany: vi.fn(),
        createMany: vi.fn(async () => ({ count: 1 })),
      },
    };
    await new TransactionsSection(reg()).restore(withIds(db, 'replace'), [
      row(),
    ]);
    expect(db.transaction.findMany).not.toHaveBeenCalled();
  });

  it('reports rows whose account or category is missing, and bad transfers', async () => {
    const db = {
      transaction: {
        findMany: vi.fn(async () => []),
        createMany: vi.fn(async () => ({ count: 0 })),
      },
    };
    const res = await new TransactionsSection(reg()).restore(withIds(db), [
      row({ accountId: 'nope' }),
      row({ categoryId: 'nope' }),
      row({ type: 'transfer', toAccountId: 'a1', categoryId: null }),
      row({ amount: '0' }),
      row({ type: 'transfer', toAccountId: 'a2', categoryId: null }),
    ]);
    expect(res).toMatchObject({ created: 1, failed: 4 });
    expect(res.problems.length).toBeGreaterThan(0);
  });
});

describe('BudgetsSection', () => {
  it('maps categories, keeps existing limits and reports orphans', async () => {
    const db = { budget: { createMany: vi.fn(async () => ({ count: 1 })) } };
    const c = ctx(db);
    c.ids.set('categories', new Map([['c1', 'y1']]));
    const res = await new BudgetsSection(reg()).restore(c, [
      {
        categoryId: 'c1',
        currency: 'MAD',
        amount: '200000',
        startsOn: '2026-11',
      },
      {
        categoryId: null,
        currency: 'MAD',
        amount: '900000',
        startsOn: '2026-11',
      },
      { categoryId: 'gone', currency: 'MAD', amount: '1', startsOn: '2026-11' },
    ]);
    expect(res).toMatchObject({ created: 1, skipped: 1, failed: 1 });
    const data = (
      db.budget.createMany.mock.calls[0] as never as [
        { data: { scopeKey: string }[] },
      ]
    )[0].data;
    expect(data.map((d) => d.scopeKey)).toEqual(['y1', 'overall']);
  });
});
