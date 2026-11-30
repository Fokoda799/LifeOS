import { breakdown, summarize } from './summary';

describe('summarize', () => {
  it('totals income, expense and net per currency, sorted by currency', () => {
    expect(
      summarize([
        { currency: 'MAD', type: 'income', sum: 500_000n },
        { currency: 'MAD', type: 'expense', sum: 120_050n },
        { currency: 'EUR', type: 'expense', sum: 2_000n },
      ]),
    ).toEqual([
      { currency: 'EUR', income: '0', expense: '2000', net: '-2000' },
      { currency: 'MAD', income: '500000', expense: '120050', net: '379950' },
    ]);
  });

  it('ignores transfers and returns nothing when there is nothing to total', () => {
    expect(summarize([{ currency: 'MAD', type: 'transfer', sum: 9n }])).toEqual(
      [],
    );
    expect(summarize([])).toEqual([]);
  });

  it('stays exact above 2^53', () => {
    const big = 9_007_199_254_740_993n;
    expect(
      summarize([{ currency: 'MAD', type: 'income', sum: big }])[0].income,
    ).toBe('9007199254740993');
  });
});

describe('breakdown', () => {
  it('sorts by currency, then largest first, and keeps uncategorized', () => {
    expect(
      breakdown([
        { categoryId: 'a', currency: 'MAD', sum: 100n },
        { categoryId: null, currency: 'MAD', sum: 900n },
        { categoryId: 'b', currency: 'EUR', sum: 5n },
        { categoryId: 'c', currency: 'MAD', sum: 400n },
      ]),
    ).toEqual([
      { categoryId: 'b', currency: 'EUR', total: '5' },
      { categoryId: null, currency: 'MAD', total: '900' },
      { categoryId: 'c', currency: 'MAD', total: '400' },
      { categoryId: 'a', currency: 'MAD', total: '100' },
    ]);
  });

  it('drops empty sums and stays exact above 2^53', () => {
    expect(breakdown([{ categoryId: 'a', currency: 'MAD', sum: 0n }])).toEqual(
      [],
    );
    expect(
      breakdown([
        { categoryId: 'a', currency: 'MAD', sum: 9_007_199_254_740_993n },
      ])[0].total,
    ).toBe('9007199254740993');
  });
});
