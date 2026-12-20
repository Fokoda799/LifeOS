import { MoneyDataPurger } from './money-data-purger';

describe('MoneyDataPurger', () => {
  it('erases transactions before the accounts and categories they reference', async () => {
    const order: string[] = [];
    const step = (name: string) => ({
      removeAllForUser: vi.fn().mockImplementation(() => {
        order.push(name);
        return Promise.resolve();
      }),
    });
    const registry = { register: vi.fn() };
    const purger = new MoneyDataPurger(
      registry as never,
      step('accounts') as never,
      step('categories') as never,
      step('transactions') as never,
      step('budgets') as never,
      step('recurring') as never,
      step('goals') as never,
      step('rates') as never,
      { export: vi.fn().mockResolvedValue({ ok: 1 }) } as never,
    );
    purger.onModuleInit();
    expect(registry.register).toHaveBeenCalledWith(purger);

    await expect(purger.export('u1')).resolves.toEqual({ ok: 1 });
    await purger.purge('u1');
    expect(order).toHaveLength(7);
    expect(order.indexOf('recurring')).toBeLessThan(order.indexOf('accounts'));
    expect(order.indexOf('transactions')).toBeLessThan(
      order.indexOf('accounts'),
    );
    expect(order.indexOf('budgets')).toBeLessThan(order.indexOf('categories'));
  });
});
