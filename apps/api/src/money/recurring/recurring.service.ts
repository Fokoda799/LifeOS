import {
  BadRequestException,
  HttpException,
  Injectable,
  Logger,
  NotFoundException,
} from '@nestjs/common';
import type {
  CreateRecurringInput,
  Recurring,
  RecurringList,
  UpdateRecurringInput,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { toDbDate } from '../transactions/transactions.mapper';
import {
  TransactionsService,
  type TransactionRefs,
} from '../transactions/transactions.service';
import { toRecurringDto, type RecurringRow } from './recurring.mapper';
import {
  dueOccurrences,
  nextOccurrence,
  skipBefore,
  todayUtc,
  type Schedule,
} from './recurring-schedule';
import { reportError } from '../../common/sentry';

const day = (d: Date | null) => (d ? d.toISOString().slice(0, 10) : null);

@Injectable()
export class RecurringService {
  private readonly logger = new Logger(RecurringService.name);

  constructor(
    private readonly prisma: PrismaService,
    private readonly transactions: TransactionsService,
  ) {}

  async list(userId: string): Promise<RecurringList> {
    const rows: RecurringRow[] =
      await this.prisma.recurringTransaction.findMany({
        where: { userId },
        orderBy: [
          { nextRunOn: { sort: 'asc', nulls: 'last' } },
          { createdAt: 'asc' },
        ],
      });
    return { recurring: rows.map(toRecurringDto) };
  }

  async get(userId: string, id: string): Promise<Recurring> {
    return toRecurringDto(await this.getOwned(userId, id));
  }

  async create(
    userId: string,
    input: CreateRecurringInput,
  ): Promise<Recurring> {
    const refs: TransactionRefs = {
      type: input.type,
      accountId: input.accountId,
      toAccountId: input.type === 'transfer' ? input.toAccountId : null,
      categoryId: input.type === 'transfer' ? null : input.categoryId,
    };
    const currency = await this.transactions.checkRefs(userId, refs);
    const interval = input.interval ?? 1;
    const next = nextOccurrence({
      startsOn: input.startsOn,
      endsOn: input.endsOn ?? null,
      frequency: input.frequency,
      interval,
      runCount: 0,
    });
    const row = await this.prisma.recurringTransaction.create({
      data: {
        userId,
        ...refs,
        currency,
        amount: BigInt(input.amount),
        note: input.note?.trim() || null,
        frequency: input.frequency,
        interval,
        startsOn: toDbDate(input.startsOn),
        endsOn: input.endsOn ? toDbDate(input.endsOn) : null,
        runCount: 0,
        nextRunOn: next ? toDbDate(next) : null,
      },
    });
    return toRecurringDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateRecurringInput,
    today = todayUtc(),
  ): Promise<Recurring> {
    const existing = await this.getOwned(userId, id);
    const refs: TransactionRefs = {
      type: existing.type,
      accountId: input.accountId ?? existing.accountId,
      toAccountId: input.toAccountId ?? existing.toAccountId,
      categoryId: input.categoryId ?? existing.categoryId,
    };
    // A rule keeps an account or category that was archived since, like a transaction does.
    const currency = await this.transactions.checkRefs(userId, refs, existing);

    const startsOn = day(existing.startsOn)!;
    const endsOn =
      input.endsOn !== undefined ? input.endsOn : day(existing.endsOn);
    if (endsOn && endsOn < startsOn) {
      throw new BadRequestException('`endsOn` must not be before `startsOn`');
    }
    const paused = input.paused ?? existing.paused;
    const schedule: Schedule = {
      startsOn,
      endsOn,
      frequency: existing.frequency,
      interval: existing.interval,
      runCount: existing.runCount,
    };
    // Occurrences missed while paused are skipped, not created in a burst.
    const runCount =
      existing.paused && !paused
        ? skipBefore(schedule, today)
        : existing.runCount;
    const next = nextOccurrence({ ...schedule, runCount });

    await this.prisma.recurringTransaction.updateMany({
      where: { id, userId },
      data: {
        accountId: refs.accountId,
        toAccountId: refs.toAccountId,
        categoryId: refs.categoryId,
        currency,
        paused,
        runCount,
        endsOn: endsOn ? toDbDate(endsOn) : null,
        nextRunOn: next ? toDbDate(next) : null,
        ...(input.amount !== undefined && { amount: BigInt(input.amount) }),
        ...(input.note !== undefined && { note: input.note?.trim() || null }),
      },
    });
    return this.get(userId, id);
  }

  /** Stops the rule. Transactions it already created stay. */
  async remove(userId: string, id: string): Promise<void> {
    const { count } = await this.prisma.recurringTransaction.deleteMany({
      where: { id, userId },
    });
    if (count === 0) throw new NotFoundException('Recurring rule not found');
  }

  /** Creates what is due for one user. Returns how many transactions were created. */
  async runDue(userId: string, today = todayUtc()): Promise<number> {
    const rules: RecurringRow[] =
      await this.prisma.recurringTransaction.findMany({
        where: { userId, paused: false, nextRunOn: { lte: toDbDate(today) } },
      });
    let created = 0;
    for (const rule of rules) {
      created += await this.processRule({ ...rule, userId }, today);
    }
    return created;
  }

  /** The daily job: everyone's due rules. A failing rule never blocks the others. */
  async runAllDue(today = todayUtc()): Promise<number> {
    const rules: (RecurringRow & { userId: string })[] =
      await this.prisma.recurringTransaction.findMany({
        where: { paused: false, nextRunOn: { lte: toDbDate(today) } },
      });
    let created = 0;
    for (const rule of rules) {
      try {
        created += await this.processRule(rule, today);
      } catch (error) {
        this.logger.error(`Recurring rule ${rule.id} failed`, error as Error);
        reportError(error, { job: 'recurring' });
      }
    }
    return created;
  }

  /**
   * Creates the due occurrences and moves the rule forward in one database transaction. The
   * update only matches the run count we read, so two runs at once can't create them twice.
   * A rule whose account or category is archived stays due ("on hold") until it is restored.
   */
  private async processRule(
    rule: RecurringRow & { userId: string },
    today: string,
  ): Promise<number> {
    const { userId } = rule;
    const schedule: Schedule = {
      startsOn: day(rule.startsOn)!,
      endsOn: day(rule.endsOn),
      frequency: rule.frequency,
      interval: rule.interval,
      runCount: rule.runCount,
    };
    const { dates, nextRunOn } = dueOccurrences(schedule, today);
    if (dates.length === 0) return 0;

    const refs: TransactionRefs = {
      type: rule.type,
      accountId: rule.accountId,
      toAccountId: rule.toAccountId,
      categoryId: rule.categoryId,
    };
    let currency: string;
    try {
      currency = await this.transactions.checkRefs(userId, refs);
    } catch (error) {
      if (error instanceof HttpException) return 0;
      throw error;
    }

    return this.prisma.$transaction(async (tx) => {
      const { count } = await tx.recurringTransaction.updateMany({
        where: { id: rule.id, userId, runCount: rule.runCount },
        data: {
          runCount: rule.runCount + dates.length,
          nextRunOn: nextRunOn ? toDbDate(nextRunOn) : null,
        },
      });
      if (count === 0) return 0;
      await tx.transaction.createMany({
        data: dates.map((date) => ({
          userId,
          ...refs,
          currency,
          amount: rule.amount,
          date: toDbDate(date),
          note: rule.note,
        })),
      });
      return dates.length;
    });
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.recurringTransaction.findFirst({
      where: { id, userId },
    });
    if (!row) throw new NotFoundException('Recurring rule not found');
    return row;
  }

  /** Used by the data-deletion job. Runs before accounts and categories are erased. */
  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.recurringTransaction.deleteMany({ where: { userId } });
  }
}
