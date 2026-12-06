import { Injectable } from '@nestjs/common';
import {
  currencySchema,
  monthSchema,
  positiveMinorUnitsSchema,
} from '@lifeos/shared';
import { z } from 'zod';
import { OVERALL } from '../../budgets/budgets.service';
import { monthStart, toMonth } from '../../budgets/budget-months';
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
  categoryId: z.string().nullable(),
  currency: currencySchema,
  amount: positiveMinorUnitsSchema,
  startsOn: monthSchema,
});

@Injectable()
export class BudgetsSection extends RegisteredSection implements BackupSection {
  readonly key = 'budgets';
  readonly order = 40;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const rows = await db.budget.findMany({
      where: { userId },
      orderBy: { startsOn: 'asc' },
    });
    return rows.map((r) => ({
      categoryId: r.categoryId,
      currency: r.currency,
      amount: r.amount.toString(),
      startsOn: toMonth(r.startsOn),
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.budget.deleteMany({ where: { userId } });
  }

  /** A limit you already set for the same scope, currency and month is kept. */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const categories = idMap(ctx, 'categories');
    const data: {
      userId: string;
      scopeKey: string;
      categoryId: string | null;
      currency: string;
      amount: bigint;
      startsOn: Date;
    }[] = [];
    for (const row of parseRows(rows, rowSchema, result)) {
      const categoryId = row.categoryId ? categories.get(row.categoryId) : null;
      if (row.categoryId && !categoryId) {
        addProblem(result, `${row.startsOn}: its category is not in the file`);
        continue;
      }
      data.push({
        userId,
        scopeKey: categoryId ?? OVERALL,
        categoryId: categoryId ?? null,
        currency: row.currency,
        amount: BigInt(row.amount),
        startsOn: monthStart(row.startsOn),
      });
    }
    for (const part of chunk(data, 2000)) {
      const { count } = await db.budget.createMany({
        data: part,
        skipDuplicates: true,
      });
      result.created += count;
      result.skipped += part.length - count;
    }
    return result;
  }
}
