import { Injectable } from '@nestjs/common';
import {
  MAX_RECURRENCE_INTERVAL,
  currencySchema,
  positiveMinorUnitsSchema,
  recurrenceFrequencySchema,
  transactionDateSchema,
  transactionTypeSchema,
} from '@lifeos/shared';
import { z } from 'zod';
import { toDbDate } from '../../transactions/transactions.mapper';
import { BackupRegistry } from '../backup-registry';
import {
  addProblem,
  chunk,
  emptyResult,
  idMap,
  parseRows,
  type BackupSection,
  type Db,
  type RestoreContext,
} from '../backup-section';
import { RegisteredSection } from './section-base';

const rowSchema = z.object({
  type: transactionTypeSchema,
  amount: positiveMinorUnitsSchema,
  currency: currencySchema,
  accountId: z.string().min(1),
  toAccountId: z.string().nullable().default(null),
  categoryId: z.string().nullable().default(null),
  note: z.string().max(200).nullable().default(null),
  frequency: recurrenceFrequencySchema,
  interval: z.number().int().min(1).max(MAX_RECURRENCE_INTERVAL),
  startsOn: transactionDateSchema,
  endsOn: transactionDateSchema.nullable().default(null),
  runCount: z.number().int().min(0),
  nextRunOn: transactionDateSchema.nullable().default(null),
  paused: z.boolean().default(false),
});

const day = (d: Date | null) => (d ? d.toISOString().slice(0, 10) : '');

const sameRule = (r: {
  type: string;
  accountId: string;
  toAccountId: string | null;
  categoryId: string | null;
  amount: string;
  frequency: string;
  interval: number;
  startsOn: string;
  note: string | null;
}) =>
  [
    r.type,
    r.accountId,
    r.toAccountId ?? '',
    r.categoryId ?? '',
    r.amount,
    r.frequency,
    r.interval,
    r.startsOn,
    (r.note ?? '').trim(),
  ].join('|');

@Injectable()
export class RecurringSection
  extends RegisteredSection
  implements BackupSection
{
  readonly key = 'recurring';
  readonly order = 60;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.recurringTransaction.findMany({
      where: { userId },
      orderBy: { createdAt: 'asc' },
    });
    return rows.map((r) => ({
      type: r.type,
      amount: r.amount.toString(),
      currency: r.currency,
      accountId: r.accountId,
      toAccountId: r.toAccountId,
      categoryId: r.categoryId,
      note: r.note,
      frequency: r.frequency,
      interval: r.interval,
      startsOn: day(r.startsOn),
      endsOn: r.endsOn ? day(r.endsOn) : null,
      runCount: r.runCount,
      nextRunOn: r.nextRunOn ? day(r.nextRunOn) : null,
      paused: r.paused,
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.recurringTransaction.deleteMany({ where: { userId } });
  }

  /**
   * Schedule state (runCount, nextRunOn) is kept as exported, so the occurrences already in
   * the restored transactions are not generated a second time.
   */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const accounts = idMap(ctx, 'accounts');
    const categories = idMap(ctx, 'categories');

    const have = new Set(
      (await db.recurringTransaction.findMany({ where: { userId } })).map((r) =>
        sameRule({
          ...r,
          amount: r.amount.toString(),
          startsOn: day(r.startsOn),
        }),
      ),
    );

    const data: Record<string, unknown>[] = [];
    for (const row of parseRows(rows, rowSchema, result)) {
      const accountId = accounts.get(row.accountId);
      const toAccountId =
        row.type === 'transfer' && row.toAccountId
          ? accounts.get(row.toAccountId)
          : null;
      const categoryId =
        row.type !== 'transfer' && row.categoryId
          ? categories.get(row.categoryId)
          : null;
      const ok =
        accountId &&
        (row.type === 'transfer'
          ? toAccountId && toAccountId !== accountId
          : categoryId);
      if (!ok) {
        addProblem(
          result,
          `${row.startsOn}: its accounts or category are missing`,
        );
        continue;
      }
      const key = sameRule({
        ...row,
        accountId,
        toAccountId: toAccountId ?? null,
        categoryId: categoryId ?? null,
      });
      if (have.has(key)) {
        result.skipped += 1;
        continue;
      }
      have.add(key);
      data.push({
        userId,
        type: row.type,
        amount: BigInt(row.amount),
        currency: row.currency,
        accountId,
        toAccountId: toAccountId ?? null,
        categoryId: categoryId ?? null,
        note: row.note?.trim() || null,
        frequency: row.frequency,
        interval: row.interval,
        startsOn: toDbDate(row.startsOn),
        endsOn: row.endsOn ? toDbDate(row.endsOn) : null,
        runCount: row.runCount,
        nextRunOn: row.nextRunOn ? toDbDate(row.nextRunOn) : null,
        paused: row.paused,
      });
    }
    for (const part of chunk(data, 2000)) {
      await db.recurringTransaction.createMany({ data: part as never });
      result.created += part.length;
    }
    return result;
  }
}
