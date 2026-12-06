import { RecurringScheduler } from './recurring.scheduler';

describe('RecurringScheduler', () => {
  it('creates what is due once a day', async () => {
    const recurring = { runAllDue: vi.fn().mockResolvedValue(3) };
    await new RecurringScheduler(recurring as never).handleCron();
    expect(recurring.runAllDue).toHaveBeenCalledOnce();
  });

  it('stays quiet when nothing was due', async () => {
    const recurring = { runAllDue: vi.fn().mockResolvedValue(0) };
    await expect(
      new RecurringScheduler(recurring as never).handleCron(),
    ).resolves.toBeUndefined();
  });
});
