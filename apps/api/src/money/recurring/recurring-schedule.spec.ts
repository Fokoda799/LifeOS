import {
  dueOccurrences,
  nextOccurrence,
  occurrenceDate,
  skipBefore,
  type Schedule,
} from './recurring-schedule';

const monthly = (over: Partial<Schedule> = {}): Schedule => ({
  startsOn: '2026-01-31',
  endsOn: null,
  frequency: 'monthly',
  interval: 1,
  runCount: 0,
  ...over,
});

describe('occurrenceDate', () => {
  it('clamps the day in short months without drifting', () => {
    const dates = [0, 1, 2, 3].map((i) =>
      occurrenceDate('2026-01-31', 'monthly', 1, i),
    );
    expect(dates).toEqual([
      '2026-01-31',
      '2026-02-28',
      '2026-03-31',
      '2026-04-30',
    ]);
  });

  it('handles weekly, every-N and year changes', () => {
    expect(occurrenceDate('2026-12-28', 'weekly', 1, 1)).toBe('2027-01-04');
    expect(occurrenceDate('2026-12-28', 'weekly', 2, 2)).toBe('2027-01-25');
    expect(occurrenceDate('2026-11-15', 'monthly', 3, 2)).toBe('2027-05-15');
    expect(occurrenceDate('2026-11-15', 'monthly', 1, 2)).toBe('2027-01-15');
  });

  it('moves a 29 February to 28 February in non-leap years', () => {
    expect(occurrenceDate('2028-02-29', 'yearly', 1, 1)).toBe('2029-02-28');
    expect(occurrenceDate('2028-02-29', 'yearly', 1, 4)).toBe('2032-02-29');
  });
});

describe('nextOccurrence', () => {
  it('is null once past the end date', () => {
    expect(nextOccurrence(monthly({ endsOn: '2026-01-31' }))).toBe(
      '2026-01-31',
    );
    expect(nextOccurrence(monthly({ endsOn: '2026-01-31', runCount: 1 }))).toBe(
      null,
    );
  });
});

describe('dueOccurrences', () => {
  it('creates nothing before the first date', () => {
    expect(dueOccurrences(monthly(), '2026-01-30')).toEqual({
      dates: [],
      nextRunOn: '2026-01-31',
    });
  });

  it('includes today and catches up on missed months, oldest first', () => {
    expect(dueOccurrences(monthly(), '2026-03-31')).toEqual({
      dates: ['2026-01-31', '2026-02-28', '2026-03-31'],
      nextRunOn: '2026-04-30',
    });
  });

  it('resumes from the run count', () => {
    expect(
      dueOccurrences(monthly({ runCount: 2 }), '2026-03-31').dates,
    ).toEqual(['2026-03-31']);
  });

  it('stops at the end date and reports the series as ended', () => {
    expect(
      dueOccurrences(monthly({ endsOn: '2026-02-28' }), '2026-12-31'),
    ).toEqual({ dates: ['2026-01-31', '2026-02-28'], nextRunOn: null });
  });

  it('caps one run and leaves the rest due', () => {
    const result = dueOccurrences(
      { ...monthly(), frequency: 'weekly', startsOn: '2020-01-01' },
      '2026-12-31',
      5,
    );
    expect(result.dates).toHaveLength(5);
    expect(result.nextRunOn).toBe('2020-02-05');
  });
});

describe('skipBefore', () => {
  it('skips everything before today but keeps today', () => {
    expect(skipBefore(monthly({ startsOn: '2026-01-15' }), '2026-04-15')).toBe(
      3,
    );
    expect(skipBefore(monthly({ startsOn: '2026-01-15' }), '2026-04-16')).toBe(
      4,
    );
  });
});
