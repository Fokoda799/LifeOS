import { NotFoundException, UnauthorizedException } from '@nestjs/common';
import { describe, expect, it, vi } from 'vitest';
import { CronController, CronRegistry } from './cron';
import { RecurringScheduler } from '../money/recurring/recurring.scheduler';
import { ToolDataPurgeService } from '../users/tools/tool-data-purge.service';

const SECRET = 'a-long-enough-secret';

function setup(secret: string | null = SECRET) {
  const registry = new CronRegistry();
  const job = vi.fn().mockResolvedValue(undefined);
  registry.register('demo', job);
  const config = { get: () => secret ?? undefined };
  return { job, controller: new CronController(registry, config as never) };
}

describe('GET /cron/:job', () => {
  it('runs the job when the bearer token matches', async () => {
    const { job, controller } = setup();
    await expect(controller.run('demo', `Bearer ${SECRET}`)).resolves.toEqual({
      job: 'demo',
      ok: true,
    });
    expect(job).toHaveBeenCalledOnce();
  });

  it('refuses a missing or wrong token without running anything', async () => {
    const { job, controller } = setup();
    await expect(controller.run('demo')).rejects.toBeInstanceOf(
      UnauthorizedException,
    );
    await expect(controller.run('demo', 'Bearer nope')).rejects.toBeInstanceOf(
      UnauthorizedException,
    );
    await expect(controller.run('demo', SECRET)).rejects.toBeInstanceOf(
      UnauthorizedException,
    );
    expect(job).not.toHaveBeenCalled();
  });

  it('is switched off when CRON_SECRET is not set', async () => {
    const { job, controller } = setup(null);
    await expect(
      controller.run('demo', 'Bearer undefined'),
    ).rejects.toBeInstanceOf(NotFoundException);
    expect(job).not.toHaveBeenCalled();
  });

  it('answers 404 for a job nobody registered', async () => {
    const { controller } = setup();
    await expect(
      controller.run('missing', `Bearer ${SECRET}`),
    ).rejects.toBeInstanceOf(NotFoundException);
  });
});

describe('jobs register themselves', () => {
  it('recurring and the tool data purge are runnable by name', async () => {
    const registry = new CronRegistry();
    const recurring = { runAllDue: vi.fn().mockResolvedValue(0) };
    new RecurringScheduler(recurring as never, registry).onModuleInit();
    const prisma = { userTool: { findMany: vi.fn().mockResolvedValue([]) } };
    new ToolDataPurgeService(
      prisma as never,
      {} as never,
      registry,
    ).onModuleInit();

    await registry.get('recurring')!();
    await registry.get('tool-data-purge')!();
    expect(recurring.runAllDue).toHaveBeenCalledOnce();
    expect(prisma.userTool.findMany).toHaveBeenCalledOnce();
  });

  it('still work without a registry (plain unit use)', () => {
    expect(() =>
      new RecurringScheduler({} as never).onModuleInit(),
    ).not.toThrow();
  });
});
