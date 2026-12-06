import { describe, expect, it, vi } from 'vitest';
import { BACKUP_VERSION, type BackupFile } from '@lifeos/shared';
import { BackupRegistry } from './backup-registry';
import { BackupService } from './backup.service';
import type { BackupSection } from './backup-section';

const file = (
  data: Record<string, unknown[]>,
  version = BACKUP_VERSION,
): BackupFile => ({
  app: 'lifeos',
  tool: 'money',
  version,
  exportedAt: '2026-12-02T10:00:00.000Z',
  data,
});

function setup() {
  const calls: string[] = [];
  const section = (key: string, order: number): BackupSection => ({
    key,
    order,
    export: vi.fn(async () => [{ from: key }]),
    wipe: vi.fn(async () => {
      calls.push(`wipe:${key}`);
    }),
    restore: vi.fn(async (_ctx, rows) => {
      calls.push(`restore:${key}`);
      return { created: rows.length, skipped: 0, failed: 0, problems: [] };
    }),
  });
  const registry = new BackupRegistry();
  const a = section('accounts', 10);
  const b = section('transactions', 50);
  registry.register(b); // registered out of order on purpose
  registry.register(a);
  const prisma = {
    $transaction: vi.fn(async (fn: (db: unknown) => unknown) => fn({})),
  };
  const service = new BackupService(prisma as never, registry);
  return { service, calls, a, b, registry, prisma };
}

describe('BackupService', () => {
  it('exports every section into one file', async () => {
    const { service } = setup();
    const out = await service.export('u1');
    expect(out).toMatchObject({
      app: 'lifeos',
      tool: 'money',
      version: BACKUP_VERSION,
    });
    expect(Object.keys(out.data)).toEqual(['accounts', 'transactions']);
  });

  it('restores in dependency order and reports each section', async () => {
    const { service, calls } = setup();
    const res = await service.restore('u1', {
      mode: 'merge',
      backup: file({ transactions: [{}, {}], accounts: [{}] }),
    });
    expect(calls).toEqual(['restore:accounts', 'restore:transactions']);
    expect(res.sections.transactions.created).toBe(2);
  });

  it('replace wipes children first, then restores', async () => {
    const { service, calls } = setup();
    await service.restore('u1', {
      mode: 'replace',
      backup: file({ accounts: [{}] }),
    });
    expect(calls).toEqual([
      'wipe:transactions',
      'wipe:accounts',
      'restore:accounts',
      'restore:transactions',
    ]);
  });

  it('treats missing sections as empty and reports unknown ones', async () => {
    const { service, b } = setup();
    const res = await service.restore('u1', {
      mode: 'merge',
      backup: file({ accounts: [{}], tasks: [{}] }),
    });
    expect(res.ignored).toEqual(['tasks']);
    expect(b.restore).toHaveBeenCalledWith(expect.anything(), []);
  });

  it('refuses a backup with nothing to restore, so replace can never just wipe', async () => {
    const { service, calls } = setup();
    await expect(
      service.restore('u1', {
        mode: 'replace',
        backup: file({ accounts: [] }),
      }),
    ).rejects.toThrow(/no data/);
    expect(calls).toEqual([]);
  });

  it('refuses a backup from a newer version', async () => {
    const { service } = setup();
    await expect(
      service.restore('u1', {
        mode: 'merge',
        backup: file({ accounts: [{}] }, BACKUP_VERSION + 1),
      }),
    ).rejects.toThrow(/newer version/);
  });

  it('lets a failing section abort the whole transaction', async () => {
    const { service, b } = setup();
    (b.restore as ReturnType<typeof vi.fn>).mockRejectedValueOnce(
      new Error('boom'),
    );
    await expect(
      service.restore('u1', {
        mode: 'replace',
        backup: file({ accounts: [{}] }),
      }),
    ).rejects.toThrow('boom');
  });

  it('refuses to register a key twice', () => {
    const { registry, a } = setup();
    expect(() => registry.register(a)).toThrow(/twice/);
  });
});
