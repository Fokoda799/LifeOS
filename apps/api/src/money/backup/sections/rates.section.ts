import { Injectable } from '@nestjs/common';
import {
  currencySchema,
  rateSchema,
  rateToScaled,
  scaledToRate,
} from '@lifeos/shared';
import { z } from 'zod';
import { BackupRegistry } from '../backup-registry';
import {
  emptyResult,
  parseRows,
  type BackupSection,
  type Db,
  type RestoreContext,
} from '../backup-section';
import { RegisteredSection } from './section-base';

const rowSchema = z.object({
  base: currencySchema,
  currency: currencySchema,
  rate: rateSchema,
});

@Injectable()
export class RatesSection extends RegisteredSection implements BackupSection {
  readonly key = 'rates';
  readonly order = 5;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.exchangeRate.findMany({
      where: { userId },
      orderBy: [{ base: 'asc' }, { currency: 'asc' }],
    });
    return rows.map((r: { base: string; currency: string; rate: bigint }) => ({
      base: r.base,
      currency: r.currency,
      rate: scaledToRate(r.rate),
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.exchangeRate.deleteMany({ where: { userId } });
  }

  /** A rate you already set is kept (merge). Replace starts from an empty table. */
  async restore({ db, userId }: RestoreContext, rows: unknown[]) {
    const result = emptyResult();
    const valid = parseRows(rows, rowSchema, result).filter(
      (r) => r.currency !== r.base,
    );
    const { count } = await db.exchangeRate.createMany({
      data: valid.map((r) => ({
        userId,
        base: r.base,
        currency: r.currency,
        rate: rateToScaled(r.rate),
      })),
      skipDuplicates: true,
    });
    result.created = count;
    result.skipped = valid.length - count;
    return result;
  }
}
