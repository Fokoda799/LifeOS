import { monthlyReport } from './report-calc';

const day = (d: string) => new Date(`${d}T00:00:00.000Z`);
const months = ['2026-09', '2026-10', '2026-11'];

describe('monthlyReport', () => {
  it('sums per month, fills quiet months with zero and orders by currency then month', () => {
    const result = monthlyReport(
      [
        {
          date: day('2026-09-03'),
          currency: 'MAD',
          type: 'income',
          sum: 500_000n,
        },
        {
          date: day('2026-09-20'),
          currency: 'MAD',
          type: 'expense',
          sum: 120_000n,
        },
        {
          date: day('2026-09-21'),
          currency: 'MAD',
          type: 'expense',
          sum: 30_000n,
        },
        {
          date: day('2026-11-01'),
          currency: 'MAD',
          type: 'expense',
          sum: 9_000n,
        },
        {
          date: day('2026-10-15'),
          currency: 'EUR',
          type: 'income',
          sum: 2_000n,
        },
      ],
      months,
    );
    expect(result).toEqual([
      {
        month: '2026-09',
        currency: 'EUR',
        income: '0',
        expense: '0',
        net: '0',
      },
      {
        month: '2026-10',
        currency: 'EUR',
        income: '2000',
        expense: '0',
        net: '2000',
      },
      {
        month: '2026-11',
        currency: 'EUR',
        income: '0',
        expense: '0',
        net: '0',
      },
      {
        month: '2026-09',
        currency: 'MAD',
        income: '500000',
        expense: '150000',
        net: '350000',
      },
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
        expense: '9000',
        net: '-9000',
      },
    ]);
  });

  it('ignores rows outside the window and returns nothing when there is nothing', () => {
    expect(monthlyReport([], months)).toEqual([]);
    expect(
      monthlyReport(
        [{ date: day('2025-01-01'), currency: 'MAD', type: 'income', sum: 1n }],
        months,
      ),
    ).toEqual([]);
  });

  it('stays exact above 2^53', () => {
    const big = 9_007_199_254_740_993n;
    const [row] = monthlyReport(
      [{ date: day('2026-09-01'), currency: 'MAD', type: 'income', sum: big }],
      ['2026-09'],
    );
    expect(row.income).toBe('9007199254740993');
    expect(row.net).toBe('9007199254740993');
  });
});
