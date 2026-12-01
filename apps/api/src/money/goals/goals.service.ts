import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_GOALS_PER_USER,
  type Contribution,
  type CreateContributionInput,
  type CreateGoalInput,
  type Goal,
  type UpdateGoalInput,
} from '@lifeos/shared';
import { PrismaService } from '../../prisma/prisma.service';
import { UsersService } from '../../users/users.service';
import { toDbDate } from '../transactions/transactions.mapper';
import { netSaved, type SumRow } from './goal-calc';
import { toContributionDto, toGoalDto } from './goals.mapper';

/** The most contributions one history request returns. */
const HISTORY_LIMIT = 200;

@Injectable()
export class GoalsService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly users: UsersService,
  ) {}

  async list(userId: string, includeArchived: boolean): Promise<Goal[]> {
    const rows = await this.prisma.goal.findMany({
      where: { userId, ...(includeArchived ? {} : { archivedAt: null }) },
      orderBy: { createdAt: 'asc' },
    });
    const saved = await this.savedByGoal(
      userId,
      rows.map((r: { id: string }) => r.id),
    );
    return rows.map((r: Parameters<typeof toGoalDto>[0]) =>
      toGoalDto(r, saved.get(r.id)),
    );
  }

  async get(userId: string, id: string): Promise<Goal> {
    const row = await this.getOwned(userId, id);
    const saved = await this.savedByGoal(userId, [id]);
    return toGoalDto(row, saved.get(id));
  }

  async create(userId: string, input: CreateGoalInput): Promise<Goal> {
    const count = await this.prisma.goal.count({ where: { userId } });
    if (count >= MAX_GOALS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_GOALS_PER_USER} goals.`,
      );
    }
    const currency =
      input.currency ?? (await this.users.findById(userId))?.currency ?? 'MAD';
    const row = await this.prisma.goal.create({
      data: {
        userId,
        name: input.name,
        icon: input.icon ?? 'wallet',
        color: input.color ?? 'teal',
        currency,
        targetAmount: BigInt(input.targetAmount),
        deadline: input.deadline ? toDbDate(input.deadline) : null,
      },
    });
    return toGoalDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateGoalInput,
  ): Promise<Goal> {
    const existing = await this.getOwned(userId, id);
    const { archived, targetAmount, deadline, ...rest } = input;
    await this.prisma.goal.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(targetAmount !== undefined && {
          targetAmount: BigInt(targetAmount),
        }),
        ...(deadline !== undefined && {
          deadline: deadline ? toDbDate(deadline) : null,
        }),
        ...(archived !== undefined && {
          archivedAt: archived ? (existing.archivedAt ?? new Date()) : null,
        }),
      },
    });
    return this.get(userId, id);
  }

  /** Deletes the goal and, with it, its contributions (the database cascades). */
  async remove(userId: string, id: string): Promise<void> {
    const { count } = await this.prisma.goal.deleteMany({
      where: { id, userId },
    });
    if (count === 0) throw new NotFoundException('Goal not found');
  }

  async contributions(userId: string, goalId: string): Promise<Contribution[]> {
    await this.getOwned(userId, goalId);
    const rows = await this.prisma.goalContribution.findMany({
      where: { userId, goalId },
      orderBy: [{ date: 'desc' }, { createdAt: 'desc' }],
      take: HISTORY_LIMIT,
    });
    return rows.map(toContributionDto);
  }

  /** A withdrawal can't take out more than is saved. Checked and written in one transaction. */
  async addContribution(
    userId: string,
    goalId: string,
    input: CreateContributionInput,
  ): Promise<Contribution> {
    const goal = await this.getOwned(userId, goalId);
    if (goal.archivedAt) throw new ConflictException('This goal is archived');
    const amount = BigInt(input.amount);

    const row = await this.prisma.$transaction(async (tx) => {
      if (input.kind === 'withdrawal') {
        const saved = netSaved(await this.sums(tx, userId, goalId));
        if (amount > saved) {
          throw new ConflictException('You can only withdraw what is saved');
        }
      }
      return tx.goalContribution.create({
        data: {
          userId,
          goalId,
          kind: input.kind,
          amount,
          date: toDbDate(input.date),
          note: input.note?.trim() || null,
        },
      });
    });
    return toContributionDto(row);
  }

  /** Removing a deposit can't leave less than zero saved. */
  async removeContribution(
    userId: string,
    goalId: string,
    id: string,
  ): Promise<void> {
    await this.prisma.$transaction(async (tx) => {
      const row = await tx.goalContribution.findFirst({
        where: { id, goalId, userId },
      });
      if (!row) throw new NotFoundException('Contribution not found');
      if (row.kind === 'deposit') {
        const saved = netSaved(await this.sums(tx, userId, goalId));
        if (saved - row.amount < 0n) {
          throw new ConflictException(
            'Removing this deposit would leave less than zero saved',
          );
        }
      }
      await tx.goalContribution.deleteMany({ where: { id, goalId, userId } });
    });
  }

  /** Used by the data-deletion job. */
  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.goalContribution.deleteMany({ where: { userId } });
    await this.prisma.goal.deleteMany({ where: { userId } });
  }

  private async getOwned(userId: string, id: string) {
    const row = await this.prisma.goal.findFirst({ where: { id, userId } });
    if (!row) throw new NotFoundException('Goal not found');
    return row;
  }

  private async sums(
    db: Pick<PrismaService, 'goalContribution'>,
    userId: string,
    goalId: string,
  ): Promise<SumRow[]> {
    const rows = await db.goalContribution.groupBy({
      by: ['goalId', 'kind'],
      where: { userId, goalId },
      _sum: { amount: true },
    });
    return rows.map((r) => ({ kind: r.kind, sum: r._sum.amount ?? 0n }));
  }

  private async savedByGoal(
    userId: string,
    ids: string[],
  ): Promise<Map<string, bigint>> {
    if (ids.length === 0) return new Map();
    const rows = await this.prisma.goalContribution.groupBy({
      by: ['goalId', 'kind'],
      where: { userId, goalId: { in: ids } },
      _sum: { amount: true },
    });
    const byGoal = new Map<string, SumRow[]>();
    for (const r of rows) {
      const list = byGoal.get(r.goalId) ?? [];
      list.push({ kind: r.kind, sum: r._sum.amount ?? 0n });
      byGoal.set(r.goalId, list);
    }
    return new Map([...byGoal].map(([id, list]) => [id, netSaved(list)]));
  }
}
