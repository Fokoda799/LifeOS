import { countKeys, duplicateKey, takeDuplicates } from './dedupe';

const row = (over = {}) => ({
  type: 'expense',
  accountId: 'a1',
  toAccountId: null as string | null,
  date: '2026-12-01',
  amount: '1000',
  note: 'Milk' as string | null,
  ...over,
});

describe('duplicates', () => {
  it('treats a missing note and an empty one alike, and ignores outer spaces', () => {
    expect(duplicateKey(row({ note: null }))).toBe(
      duplicateKey(row({ note: '' })),
    );
    expect(duplicateKey(row({ note: ' Milk ' }))).toBe(duplicateKey(row()));
    expect(duplicateKey(row({ amount: '1001' }))).not.toBe(duplicateKey(row()));
  });

  it('skips only as many lines as you already have', () => {
    const existing = countKeys([row()]);
    const { fresh, duplicates } = takeDuplicates(
      [row({ id: 1 }), row({ id: 2 }), row({ date: '2026-12-02', id: 3 })],
      existing,
    );
    expect(duplicates).toHaveLength(1);
    expect(fresh.map((r) => (r as unknown as { id: number }).id)).toEqual([
      2, 3,
    ]);
  });

  it('does not change the counts it is given', () => {
    const existing = countKeys([row()]);
    takeDuplicates([row()], existing);
    expect(existing.get(duplicateKey(row()))).toBe(1);
  });
});
