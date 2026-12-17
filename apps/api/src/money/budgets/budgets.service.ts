import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import type {
  Budget,
  BudgetHistory,
  BudgetHistoryQuery,
  BudgetsResponse,
  Converter,
  SetBudgetInput,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { RatesService } from '../rates/rates.service';
import {
  effectiveRows,
  monthTotals,
  toBudgetDto,
  withProgress,
  type BudgetRow,
  type SpentRow,
} from './budget-calc';
import { addMonths, monthStart } from './budget-months';

export const OVERALL = 'overall';

@Injectable()
export class BudgetsService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly rates: RatesService,
  ) {}

  /** The budgets in force in a month, with what was spent against each. */
  async list(userId: string, month: string): Promise<BudgetsResponse> {
    const rows = await this.rowsUpTo(userId, month);
    const effective = effectiveRows(rows, monthStart(month));
    const spent = effective.length ? await this.spentIn(userId, month) : [];
    return {
      month,
      budgets: withProgress(effective, spent)
        .map(toBudgetDto)
        // The overall limit first, then by id so the order is stable.
        .sort(
          (a, b) =>
            Number(b.categoryId === null) - Number(a.categoryId === null) ||
            a.id.localeCompare(b.id),
        ),
    };
  }

  /** Limit, spent and leftover for each of the last N months, oldest first. */
  async history(
    userId: string,
    { month, months }: BudgetHistoryQuery,
  ): Promise<BudgetHistory> {
    const rows = await this.rowsUpTo(userId, month);
    const list = Array.from({ length: months }, (_, i) =>
      addMonths(month, i - (months - 1)),
    );
    // One lookup of the rates for all the months, not one per month.
    const converter = rows.length
      ? await this.rates.converter(userId)
      : undefined;
    const perMonth = await Promise.all(
      list.map(async (m) => {
        const effective = effectiveRows(rows, monthStart(m));
        if (effective.length === 0) return [];
        const spent = await this.spentIn(userId, m, converter);
        return monthTotals(m, withProgress(effective, spent));
      }),
    );
    return { months: perMonth.flat() };
  }

  /** Sets the limit from `from` onwards. Anything planned for later months is replaced. */
  async set(userId: string, input: SetBudgetInput): Promise<Budget> {
    if (input.categoryId) {
      const category = await this.prisma.category.findFirst({
        where: { id: input.categoryId, userId },
      });
      if (!category) throw new NotFoundException('Category not found');
      if (category.kind !== 'expense') {
        throw new BadRequestException(
          'Only expense categories can have a budget',
        );
      }
      if (category.archivedAt) {
        throw new ConflictException('This category is archived');
      }
    }
    const scopeKey = input.categoryId ?? OVERALL;
    const startsOn = monthStart(input.from);

    await this.prisma.$transaction(async (tx) => {
      await tx.budget.deleteMany({
        where: {
          userId,
          scopeKey,
          currency: input.currency,
          startsOn: { gt: startsOn },
        },
      });
      await tx.budget.upsert({
        where: {
          userId_scopeKey_currency_startsOn: {
            userId,
            scopeKey,
            currency: input.currency,
            startsOn,
          },
        },
        update: { amount: BigInt(input.amount) },
        create: {
          userId,
          scopeKey,
          categoryId: input.categoryId,
          currency: input.currency,
          amount: BigInt(input.amount),
          startsOn,
        },
      });
    });

    const { budgets } = await this.list(userId, input.from);
    const saved = budgets.find(
      (b) => b.categoryId === input.categoryId && b.currency === input.currency,
    );
    if (!saved) throw new NotFoundException('Budget not found');
    return saved;
  }

  /** Ends a budget from `from` onwards. Earlier months keep it, so their history stays. */
  async remove(userId: string, id: string, from: string): Promise<void> {
    const row = await this.prisma.budget.findFirst({ where: { id, userId } });
    if (!row) throw new NotFoundException('Budget not found');
    const fromDate = monthStart(from);
    if (fromDate < row.startsOn) {
      throw new BadRequestException('That month is before this budget starts');
    }

    await this.prisma.$transaction(async (tx) => {
      await tx.budget.deleteMany({
        where: {
          userId,
          scopeKey: row.scopeKey,
          currency: row.currency,
          startsOn: { gte: fromDate },
        },
      });
      const previous = await tx.budget.findFirst({
        where: {
          userId,
          scopeKey: row.scopeKey,
          currency: row.currency,
          startsOn: { lt: fromDate },
        },
        orderBy: { startsOn: 'desc' },
      });
      // Earlier months keep their limit, so mark where it stops.
      if (previous && previous.amount > 0n) {
        await tx.budget.create({
          data: {
            userId,
            scopeKey: row.scopeKey,
            categoryId: row.categoryId,
            currency: row.currency,
            amount: 0n,
            startsOn: fromDate,
          },
        });
      }
    });
  }

  /** Used by the data-deletion job. */
  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.budget.deleteMany({ where: { userId } });
  }

  private async rowsUpTo(userId: string, month: string): Promise<BudgetRow[]> {
    return this.prisma.budget.findMany({
      where: { userId, startsOn: { lte: monthStart(month) } },
    });
  }

  /** Expenses in one month, per category and currency. */
  private async spentIn(
    userId: string,
    month: string,
    rates?: Converter,
  ): Promise<SpentRow[]> {
    const groups = await this.prisma.transaction.groupBy({
      by: ['categoryId', 'currency'],
      where: {
        userId,
        type: 'expense',
        date: { gte: monthStart(month), lt: monthStart(addMonths(month, 1)) },
      },
      _sum: { amount: true },
    });
    const rows: SpentRow[] = groups.map(
      (g: {
        categoryId: string | null;
        currency: string;
        _sum: { amount: bigint | null };
      }) => ({
        categoryId: g.categoryId,
        currency: g.currency,
        sum: g._sum.amount ?? 0n,
      }),
    );
    // Spending in other currencies also counts toward limits in the main currency, at your rates.
    const converter = rates ?? (await this.rates.converter(userId));
    const converted: SpentRow[] = [];
    for (const r of rows) {
      if (r.currency === converter.base) continue;
      const sum = converter.convert(r.sum.toString(), r.currency);
      if (sum !== null) {
        converted.push({
          categoryId: r.categoryId,
          currency: converter.base,
          sum: BigInt(sum),
        });
      }
    }
    return [...rows, ...converted];
  }
}
