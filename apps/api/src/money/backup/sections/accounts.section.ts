import { Injectable } from '@nestjs/common';
import {
  accountTypeSchema,
  currencySchema,
  minorUnitsSchema,
} from '@lifeos/shared';
import { z } from 'zod';
import { BackupRegistry } from '../backup-registry';
import {
  emptyResult,
  idMap,
  parseRows,
  type BackupSection,
  type Db,
  type RestoreContext,
} from '../backup-section';
import { RegisteredSection } from './section-base';

const rowSchema = z.object({
  id: z.string().min(1),
  name: z.string().trim().min(1).max(60),
  type: accountTypeSchema,
  currency: currencySchema,
  openingBalance: minorUnitsSchema,
  archivedAt: z.iso.datetime().nullable().default(null),
});

const key = (name: string, currency: string) =>
  `${name.toLowerCase()}|${currency}`;

@Injectable()
export class AccountsSection
  extends RegisteredSection
  implements BackupSection
{
  readonly key = 'accounts';
  readonly order = 10;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.account.findMany({
      where: { userId },
      orderBy: { createdAt: 'asc' },
    });
    return rows.map((r) => ({
      id: r.id,
      name: r.name,
      type: r.type,
      currency: r.currency,
      openingBalance: r.openingBalance.toString(),
      archivedAt: r.archivedAt?.toISOString() ?? null,
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.account.deleteMany({ where: { userId } });
  }

  /** Matched by name and currency, so merging never creates a second "Cash (MAD)". */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const map = idMap(ctx, this.key);
    const existing = await db.account.findMany({ where: { userId } });
    const byKey = new Map(existing.map((a) => [key(a.name, a.currency), a.id]));
    for (const row of parseRows(rows, rowSchema, result)) {
      const have = byKey.get(key(row.name, row.currency));
      if (have) {
        map.set(row.id, have);
        result.skipped += 1;
        continue;
      }
      const created = await db.account.create({
        data: {
          userId,
          name: row.name,
          type: row.type,
          currency: row.currency,
          openingBalance: BigInt(row.openingBalance),
          archivedAt: row.archivedAt ? new Date(row.archivedAt) : null,
        },
      });
      map.set(row.id, created.id);
      byKey.set(key(row.name, row.currency), created.id);
      result.created += 1;
    }
    return result;
  }
}
