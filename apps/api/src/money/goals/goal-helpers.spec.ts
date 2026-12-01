import { goalProgress, monthlyNeeded } from '@lifeos/shared';
import { netSaved } from './goal-calc';

describe('goalProgress', () => {
  it('rounds down, and reaches 100 only at the target', () => {
    expect(goalProgress('0', '100000')).toEqual({ percent: 0, reached: false });
    expect(goalProgress('99999', '100000')).toEqual({
      percent: 99,
      reached: false,
    });
    expect(goalProgress('100000', '100000')).toEqual({
      percent: 100,
      reached: true,
    });
    expect(goalProgress('250000', '100000')).toEqual({
      percent: 100,
      reached: true,
    });
  });

  it('copes with a zero target and stays exact above 2^53', () => {
    expect(goalProgress('5', '0')).toEqual({ percent: 0, reached: false });
    expect(goalProgress('9007199254740993', '9007199254740993').reached).toBe(
      true,
    );
  });
});

describe('monthlyNeeded', () => {
  it('splits what is left over the months to the deadline, rounding up', () => {
    // 3 months from 15 Nov to 15 Feb, 100,000 left.
    expect(monthlyNeeded('0', '100000', '2027-02-15', '2026-11-15')).toBe(
      '33334',
    );
    expect(monthlyNeeded('40000', '100000', '2027-02-15', '2026-11-15')).toBe(
      '20000',
    );
  });

  it('counts a started month as a whole one and never divides by zero', () => {
    expect(monthlyNeeded('0', '90000', '2026-12-20', '2026-11-30')).toBe(
      '90000',
    );
    expect(monthlyNeeded('0', '90000', '2027-01-05', '2026-11-30')).toBe(
      '45000',
    );
    expect(monthlyNeeded('0', '90000', '2026-11-30', '2026-11-30')).toBe(
      '90000',
    );
  });

  it('is null without a deadline, once reached, or after the deadline', () => {
    expect(monthlyNeeded('0', '1000', null, '2026-11-30')).toBeNull();
    expect(
      monthlyNeeded('1000', '1000', '2027-01-01', '2026-11-30'),
    ).toBeNull();
    expect(monthlyNeeded('0', '1000', '2026-11-29', '2026-11-30')).toBeNull();
  });
});

describe('netSaved', () => {
  it('is deposits minus withdrawals and never negative', () => {
    expect(
      netSaved([
        { kind: 'deposit', sum: 5_000n },
        { kind: 'withdrawal', sum: 1_200n },
      ]),
    ).toBe(3_800n);
    expect(netSaved([{ kind: 'withdrawal', sum: 10n }])).toBe(0n);
    expect(netSaved([])).toBe(0n);
  });
});
