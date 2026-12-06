import { Injectable } from '@nestjs/common';
import {
  currencySchema,
  positiveMinorUnitsSchema,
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
import { countKeys, takeDuplicates, type KeyedRow } from '../dedupe';
import { RegisteredSection } from './section-base';

const rowSchema = z.object({
  type: transactionTypeSchema,
  amount: positiveMinorUnitsSchema,
  currency: currencySchema,
  accountId: z.string().min(1),
  toAccountId: z.string().nullable().default(null),
  categoryId: z.string().nullable().default(null),
  date: transactionDateSchema,
  note: z.string().max(200).nullable().default(null),
});

type Mapped = KeyedRow & {
  type: z.infer<typeof transactionTypeSchema>;
  currency: string;
  categoryId: string | null;
};

@Injectable()
export class TransactionsSection
  extends RegisteredSection
  implements BackupSection
{
  readonly key = 'transactions';
  readonly order = 50;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.transaction.findMany({
      where: { userId },
      orderBy: [{ date: 'asc' }, { createdAt: 'asc' }],
    });
    return rows.map((r) => ({
      type: r.type,
      amount: r.amount.toString(),
      currency: r.currency,
      accountId: r.accountId,
      toAccountId: r.toAccountId,
      categoryId: r.categoryId,
      date: r.date.toISOString().slice(0, 10),
      note: r.note,
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.transaction.deleteMany({ where: { userId } });
  }

  /** Same account, date, type, amount and note as one you have: skipped, counted one by one. */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const accounts = idMap(ctx, 'accounts');
    const categories = idMap(ctx, 'categories');

    const mapped: Mapped[] = [];
    for (const row of parseRows(rows, rowSchema, result)) {
      const accountId = accounts.get(row.accountId);
      if (!accountId) {
        addProblem(result, `${row.date}: its account is not in the file`);
        continue;
      }
      if (row.type === 'transfer') {
        const toAccountId = row.toAccountId && accounts.get(row.toAccountId);
        if (!toAccountId || toAccountId === accountId) {
          addProblem(result, `${row.date}: a transfer needs two accounts`);
          continue;
        }
        mapped.push({ ...row, accountId, toAccountId, categoryId: null });
        continue;
      }
      const categoryId = row.categoryId && categories.get(row.categoryId);
      if (!categoryId) {
        addProblem(result, `${row.date}: its category is not in the file`);
        continue;
      }
      mapped.push({ ...row, accountId, toAccountId: null, categoryId });
    }

    let fresh = mapped;
    if (ctx.mode === 'merge' && mapped.length > 0) {
      const days = mapped.map((m) => m.date).sort();
      const have = await db.transaction.findMany({
        where: {
          userId,
          date: {
            gte: toDbDate(days[0]),
            lte: toDbDate(days[days.length - 1]),
          },
        },
        select: {
          type: true,
          accountId: true,
          toAccountId: true,
          date: true,
          amount: true,
          note: true,
        },
      });
      const split = takeDuplicates(
        mapped,
        countKeys(
          have.map((h) => ({
            type: h.type,
            accountId: h.accountId,
            toAccountId: h.toAccountId,
            date: h.date.toISOString().slice(0, 10),
            amount: h.amount.toString(),
            note: h.note,
          })),
        ),
      );
      fresh = split.fresh;
      result.skipped += split.duplicates.length;
    }

    for (const part of chunk(fresh, 2000)) {
      await db.transaction.createMany({
        data: part.map((t) => ({
          userId,
          type: t.type,
          amount: BigInt(t.amount),
          currency: t.currency,
          accountId: t.accountId,
          toAccountId: t.toAccountId,
          categoryId: t.categoryId,
          date: toDbDate(t.date),
          note: t.note?.trim() || null,
        })),
      });
      result.created += part.length;
    }
    return result;
  }
}
