import { describe, expect, it } from 'vitest';
import {
  convertMinor,
  makeConverter,
  mergeCategories,
  mergeMonthly,
  parseRate,
  rateToScaled,
  scaledToRate,
  totalInBase,
} from '@lifeos/shared';

const eur = rateToScaled('10.8');

describe('rate text', () => {
  it('parses typed rates', () => {
    expect(parseRate('10.8')).toBe('10.8');
    expect(parseRate('10,8')).toBe('10.8');
    expect(parseRate(' ٢٫٥ ')).toBe('2.5');
    expect(parseRate('0.000064')).toBe('0.000064');
    expect(parseRate('007')).toBe('7');
  });
  it('rejects invalid ones', () => {
    for (const bad of [
      '',
      '0',
      '0.0',
      '-1',
      'abc',
      '1.2.3',
      '1.1234567891',
      '1e5',
    ])
      expect(parseRate(bad)).toBeNull();
  });
  it('round-trips the scaled form', () => {
    expect(rateToScaled('10.8')).toBe(10_800_000_000n);
    expect(scaledToRate(10_800_000_000n)).toBe('10.8');
    expect(scaledToRate(rateToScaled('0.000064'))).toBe('0.000064');
    expect(scaledToRate(rateToScaled('3'))).toBe('3');
  });
});

describe('convertMinor', () => {
  it('converts minor units exactly', () => {
    // 100.00 EUR at 10.8 = 1080.00 MAD
    expect(convertMinor('10000', 'EUR', 'MAD', eur)).toBe(108000n);
    // 1.00 EUR = 10.80 MAD
    expect(convertMinor(100n, 'EUR', 'MAD', eur)).toBe(1080n);
  });
  it('rounds half away from zero and handles negatives', () => {
    // 0.01 EUR at 10.85 = 0.1085 MAD = 0.11 -> 11 minor units
    expect(convertMinor(1n, 'EUR', 'MAD', rateToScaled('10.85'))).toBe(11n);
    expect(convertMinor(-1n, 'EUR', 'MAD', rateToScaled('10.85'))).toBe(-11n);
    expect(convertMinor(1n, 'EUR', 'MAD', rateToScaled('10.4'))).toBe(10n);
  });
  it('respects currencies with different minor units', () => {
    // 1000 JPY (0 digits) at 0.07 MAD = 70.00 MAD -> 7000
    expect(convertMinor(1000n, 'JPY', 'MAD', rateToScaled('0.07'))).toBe(7000n);
    // 10.00 MAD at 0.1 KWD (3 digits) = 1.000 KWD -> 1000
    expect(convertMinor(1000n, 'MAD', 'KWD', rateToScaled('0.1'))).toBe(1000n);
  });
  it('leaves the same currency alone', () => {
    expect(convertMinor('123', 'MAD', 'MAD', 1n)).toBe(123n);
  });
});

describe('converter helpers', () => {
  const conv = makeConverter('MAD', [{ currency: 'EUR', rate: '10.8' }]);
  it('totals across currencies and reports missing rates', () => {
    expect(
      totalInBase(
        [
          { currency: 'MAD', amount: '5000' },
          { currency: 'EUR', amount: '10000' },
          { currency: 'USD', amount: '100' },
        ],
        conv,
      ),
    ).toEqual({ total: '113000', missing: ['USD'] });
  });
  it('merges a monthly report into the main currency', () => {
    const rows = [
      {
        month: '2026-10',
        currency: 'MAD',
        income: '100000',
        expense: '40000',
        net: '60000',
      },
      {
        month: '2026-10',
        currency: 'EUR',
        income: '1000',
        expense: '500',
        net: '500',
      },
      {
        month: '2026-11',
        currency: 'EUR',
        income: '0',
        expense: '100',
        net: '-100',
      },
    ];
    expect(mergeMonthly(rows, conv)).toEqual([
      {
        month: '2026-10',
        currency: 'MAD',
        income: '110800',
        expense: '45400',
        net: '65400',
      },
      {
        month: '2026-11',
        currency: 'MAD',
        income: '0',
        expense: '1080',
        net: '-1080',
      },
    ]);
    expect(
      mergeMonthly([...rows, { ...rows[0], currency: 'USD' }], conv),
    ).toBeNull();
  });
  it('merges categories largest first', () => {
    const items = [
      { categoryId: 'a', currency: 'MAD', total: '1000' },
      { categoryId: 'b', currency: 'EUR', total: '500' },
      { categoryId: 'a', currency: 'EUR', total: '100' },
    ];
    expect(mergeCategories(items, conv)).toEqual([
      { categoryId: 'b', currency: 'MAD', total: '5400' },
      { categoryId: 'a', currency: 'MAD', total: '2080' },
    ]);
    expect(
      mergeCategories(
        [{ categoryId: null, currency: 'USD', total: '1' }],
        conv,
      ),
    ).toBeNull();
  });
});
