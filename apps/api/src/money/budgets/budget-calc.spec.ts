import {
  effectiveRows,
  monthTotals,
  toBudgetDto,
  withProgress,
  type BudgetRow,
} from './budget-calc';
import { addMonths, monthStart } from './budget-months';

const row = (over: Partial<BudgetRow> = {}): BudgetRow => ({
  id: 'b1',
  categoryId: 'k1',
  scopeKey: 'k1',
  currency: 'MAD',
  amount: 100_000n,
  startsOn: monthStart('2026-01'),
  ...over,
});

describe('months', () => {
  it('moves across year ends', () => {
    expect(addMonths('2026-11', 1)).toBe('2026-12');
    expect(addMonths('2026-12', 1)).toBe('2027-01');
    expect(addMonths('2026-01', -1)).toBe('2025-12');
  });
});

describe('effectiveRows', () => {
  it('uses the latest limit that started on or before the month', () => {
    const rows = [
      row({ id: 'old', amount: 100n, startsOn: monthStart('2026-01') }),
      row({ id: 'new', amount: 200n, startsOn: monthStart('2026-06') }),
    ];
    expect(effectiveRows(rows, monthStart('2026-05')).map((r) => r.id)).toEqual(
      ['old'],
    );
    expect(effectiveRows(rows, monthStart('2026-06')).map((r) => r.id)).toEqual(
      ['new'],
    );
    expect(effectiveRows(rows, monthStart('2027-02')).map((r) => r.id)).toEqual(
      ['new'],
    );
  });

  it('has nothing before the first limit starts', () => {
    expect(effectiveRows([row()], monthStart('2025-12'))).toEqual([]);
  });

  it('treats a zero amount as the end of the budget, but only from that month on', () => {
    const rows = [
      row({ id: 'a', amount: 100n, startsOn: monthStart('2026-01') }),
      row({ id: 'end', amount: 0n, startsOn: monthStart('2026-04') }),
    ];
    expect(effectiveRows(rows, monthStart('2026-03')).map((r) => r.id)).toEqual(
      ['a'],
    );
    expect(effectiveRows(rows, monthStart('2026-04'))).toEqual([]);
  });

  it('keeps separate limits per category and per currency', () => {
    const rows = [
      row({ id: 'a' }),
      row({ id: 'b', categoryId: 'k2', scopeKey: 'k2' }),
      row({ id: 'c', currency: 'EUR' }),
      row({ id: 'o', categoryId: null, scopeKey: 'overall' }),
    ];
    expect(effectiveRows(rows, monthStart('2026-02'))).toHaveLength(4);
  });
});

describe('withProgress', () => {
  const spent = [
    { categoryId: 'k1', currency: 'MAD', sum: 30_000n },
    { categoryId: 'k2', currency: 'MAD', sum: 20_000n },
    { categoryId: 'k1', currency: 'EUR', sum: 999n },
  ];

  it('counts a category limit against that category and currency only', () => {
    const [p] = withProgress([row()], spent);
    expect(p.spent).toBe(30_000n);
  });

  it('counts the overall limit against every category in its currency', () => {
    const [p] = withProgress(
      [row({ categoryId: null, scopeKey: 'overall' })],
      spent,
    );
    expect(p.spent).toBe(50_000n);
  });

  it('shows remaining as a negative number when over budget', () => {
    const dto = toBudgetDto({ row: row({ amount: 10_000n }), spent: 12_500n });
    expect(dto).toMatchObject({
      amount: '10000',
      spent: '12500',
      remaining: '-2500',
      startsOn: '2026-01',
    });
  });
});

describe('monthTotals', () => {
  it('uses the overall limit when there is one', () => {
    const progress = withProgress(
      [
        row({ categoryId: null, scopeKey: 'overall', amount: 300_000n }),
        row({ amount: 50_000n }),
      ],
      [{ categoryId: 'k1', currency: 'MAD', sum: 70_000n }],
    );
    expect(monthTotals('2026-11', progress)).toEqual([
      {
        month: '2026-11',
        currency: 'MAD',
        limit: '300000',
        spent: '70000',
        leftover: '230000',
      },
    ]);
  });

  it('adds up the category limits and their spending when there is no overall limit', () => {
    const progress = withProgress(
      [
        row({ amount: 50_000n }),
        row({ id: 'b2', categoryId: 'k2', scopeKey: 'k2', amount: 40_000n }),
      ],
      [
        { categoryId: 'k1', currency: 'MAD', sum: 60_000n },
        { categoryId: 'k3', currency: 'MAD', sum: 99_999n }, // no budget, not counted
      ],
    );
    expect(monthTotals('2026-11', progress)[0]).toMatchObject({
      limit: '90000',
      spent: '60000',
      leftover: '30000',
    });
  });
});
