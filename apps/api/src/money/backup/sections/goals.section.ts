import { ConflictException, Injectable } from '@nestjs/common';
import {
  MAX_GOALS_PER_USER,
  categoryColorSchema,
  categoryIconSchema,
  contributionKindSchema,
  currencySchema,
  positiveMinorUnitsSchema,
  transactionDateSchema,
} from '@lifeos/shared';
import { z } from 'zod';
import { BackupRegistry } from '../backup-registry';
import {
  chunk,
  emptyResult,
  idMap,
  parseRows,
  type BackupSection,
  type Db,
  type RestoreContext,
} from '../backup-section';
import { toDbDate } from '../../transactions/transactions.mapper';
import { RegisteredSection } from './section-base';

const contributionSchema = z.object({
  kind: contributionKindSchema,
  amount: positiveMinorUnitsSchema,
  date: transactionDateSchema,
  note: z.string().max(200).nullable().default(null),
});

const rowSchema = z.object({
  id: z.string().min(1),
  name: z.string().trim().min(1).max(60),
  icon: categoryIconSchema,
  color: categoryColorSchema,
  currency: currencySchema,
  targetAmount: positiveMinorUnitsSchema,
  deadline: transactionDateSchema.nullable().default(null),
  archivedAt: z.iso.datetime().nullable().default(null),
  contributions: z.array(z.unknown()).default([]),
});

const key = (name: string, currency: string) =>
  `${name.toLowerCase()}|${currency}`;

/** Goals carry their deposits and withdrawals inside each row. */
@Injectable()
export class GoalsSection extends RegisteredSection implements BackupSection {
  readonly key = 'goals';
  readonly order = 30;

  constructor(registry: BackupRegistry) {
    super(registry);
  }

  async export(userId: string, db: Db) {
    const [goals, contributions] = await Promise.all([
      db.goal.findMany({ where: { userId }, orderBy: { createdAt: 'asc' } }),
      db.goalContribution.findMany({
        where: { userId },
        orderBy: [{ date: 'asc' }, { createdAt: 'asc' }],
      }),
    ]);
    return goals.map((g) => ({
      id: g.id,
      name: g.name,
      icon: g.icon,
      color: g.color,
      currency: g.currency,
      targetAmount: g.targetAmount.toString(),
      deadline: g.deadline?.toISOString().slice(0, 10) ?? null,
      archivedAt: g.archivedAt?.toISOString() ?? null,
      contributions: contributions
        .filter((c) => c.goalId === g.id)
        .map((c) => ({
          kind: c.kind,
          amount: c.amount.toString(),
          date: c.date.toISOString().slice(0, 10),
          note: c.note,
        })),
    }));
  }

  async wipe(userId: string, db: Db) {
    await db.goalContribution.deleteMany({ where: { userId } });
    await db.goal.deleteMany({ where: { userId } });
  }

  /** Matched by name and currency. A goal you already have keeps its own history. */
  async restore(ctx: RestoreContext, rows: unknown[]) {
    const { db, userId } = ctx;
    const result = emptyResult();
    const map = idMap(ctx, this.key);
    const existing = await db.goal.findMany({ where: { userId } });
    const byKey = new Map(existing.map((g) => [key(g.name, g.currency), g.id]));
    let total = existing.length;

    for (const row of parseRows(rows, rowSchema, result)) {
      const have = byKey.get(key(row.name, row.currency));
      if (have) {
        map.set(row.id, have);
        result.skipped += 1;
        continue;
      }
      if (total >= MAX_GOALS_PER_USER) {
        throw new ConflictException('This would pass the goal limit');
      }
      const goal = await db.goal.create({
        data: {
          userId,
          name: row.name,
          icon: row.icon,
          color: row.color,
          currency: row.currency,
          targetAmount: BigInt(row.targetAmount),
          deadline: row.deadline ? toDbDate(row.deadline) : null,
          archivedAt: row.archivedAt ? new Date(row.archivedAt) : null,
        },
      });
      total += 1;
      map.set(row.id, goal.id);
      byKey.set(key(row.name, row.currency), goal.id);
      result.created += 1;

      const items = parseRows(row.contributions, contributionSchema, result);
      for (const part of chunk(items, 2000)) {
        await db.goalContribution.createMany({
          data: part.map((c) => ({
            userId,
            goalId: goal.id,
            kind: c.kind,
            amount: BigInt(c.amount),
            date: toDbDate(c.date),
            note: c.note,
          })),
        });
      }
    }
    return result;
  }
}
