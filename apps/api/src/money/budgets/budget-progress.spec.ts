import { budgetProgress } from '@lifeos/shared';

describe('budgetProgress', () => {
  it('is ok below 80%, warning from 80% up to the limit, over past it', () => {
    expect(budgetProgress('0', '100000')).toEqual({ percent: 0, tone: 'ok' });
    expect(budgetProgress('79999', '100000')).toEqual({
      percent: 79,
      tone: 'ok',
    });
    expect(budgetProgress('80000', '100000')).toEqual({
      percent: 80,
      tone: 'warning',
    });
    expect(budgetProgress('100000', '100000')).toEqual({
      percent: 100,
      tone: 'warning',
    });
    expect(budgetProgress('100001', '100000')).toEqual({
      percent: 100,
      tone: 'over',
    });
    expect(budgetProgress('250000', '100000')).toEqual({
      percent: 250,
      tone: 'over',
    });
  });

  it('never divides by a missing limit', () => {
    expect(budgetProgress('500', '0')).toEqual({ percent: 0, tone: 'ok' });
  });

  it('is exact for amounts above 2^53', () => {
    expect(budgetProgress('9007199254740993', '9007199254740993').tone).toBe(
      'warning',
    );
  });
});
