import {
  budgetHistoryQuerySchema,
  listBudgetsQuerySchema,
  setBudgetSchema,
} from '@lifeos/shared';

const id = `c${'x'.repeat(24)}`;

describe('budget schemas', () => {
  it('accepts a category or overall limit with a positive amount and a month', () => {
    const base = { currency: 'MAD', amount: '150000', from: '2026-11' };
    expect(setBudgetSchema.safeParse({ ...base, categoryId: id }).success).toBe(
      true,
    );
    expect(
      setBudgetSchema.safeParse({ ...base, categoryId: null }).success,
    ).toBe(true);
  });

  it('rejects zero or negative limits, bad months and unknown fields', () => {
    const ok = {
      categoryId: null,
      currency: 'MAD',
      amount: '100',
      from: '2026-11',
    };
    for (const amount of ['0', '-5', '1.5']) {
      expect(setBudgetSchema.safeParse({ ...ok, amount }).success).toBe(false);
    }
    for (const from of ['2026-13', '2026-1', '2026-11-01', 'nov']) {
      expect(setBudgetSchema.safeParse({ ...ok, from }).success).toBe(false);
    }
    expect(setBudgetSchema.safeParse({ ...ok, extra: 1 }).success).toBe(false);
  });

  it('needs a month to list and caps the history length', () => {
    expect(listBudgetsQuerySchema.safeParse({}).success).toBe(false);
    expect(budgetHistoryQuerySchema.parse({ month: '2026-11' }).months).toBe(6);
    expect(
      budgetHistoryQuerySchema.safeParse({ month: '2026-11', months: '13' })
        .success,
    ).toBe(false);
  });
});
