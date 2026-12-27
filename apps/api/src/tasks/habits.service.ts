import {
  BadRequestException,
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  HABIT_EDIT_DAYS,
  HABIT_LOOKBACK_DAYS,
  HABIT_RECENT_DAYS,
  MAX_HABITS_PER_USER,
  addDays,
  habitStats,
  type CategoryColor,
  type CreateHabitInput,
  type Habit,
  type HabitCheckinInput,
  type UpdateHabitInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { fromDbDay, toDbDay } from './tasks.mapper';

type HabitRow = {
  id: string;
  name: string;
  color: string;
  days: number[];
  createdAt: Date;
};

const sortDays = (days: number[]) => [...days].sort((a, b) => a - b);

export function toHabitDto(
  row: HabitRow,
  doneDays: string[],
  today: string,
): Habit {
  const recentFrom = addDays(today, -(HABIT_RECENT_DAYS - 1));
  return {
    id: row.id,
    name: row.name,
    color: row.color as CategoryColor,
    days: sortDays(row.days),
    ...habitStats(row.days, doneDays, today),
    recentDone: doneDays.filter((d) => d >= recentFrom && d <= today).sort(),
    createdAt: row.createdAt.toISOString(),
  };
}

@Injectable()
export class HabitsService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string, today: string): Promise<Habit[]> {
    const habits: HabitRow[] = await this.prisma.habit.findMany({
      where: { userId },
      orderBy: { createdAt: 'asc' },
      take: MAX_HABITS_PER_USER,
    });
    if (habits.length === 0) return [];
    const rows: { habitId: string; day: Date }[] =
      await this.prisma.habitCheckin.findMany({
        where: {
          userId,
          day: {
            gte: toDbDay(addDays(today, -(HABIT_LOOKBACK_DAYS - 1))),
            lte: toDbDay(today),
          },
        },
        select: { habitId: true, day: true },
      });
    const byHabit = new Map<string, string[]>();
    for (const { habitId, day } of rows) {
      byHabit.set(habitId, [...(byHabit.get(habitId) ?? []), fromDbDay(day)]);
    }
    return habits.map((h) => toHabitDto(h, byHabit.get(h.id) ?? [], today));
  }

  async create(userId: string, input: CreateHabitInput): Promise<Habit> {
    const count = await this.prisma.habit.count({ where: { userId } });
    if (count >= MAX_HABITS_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_HABITS_PER_USER} habits.`,
      );
    }
    const row = await this.prisma.habit.create({
      data: {
        userId,
        name: input.name,
        color: input.color ?? 'green',
        days: sortDays(input.days ?? [0, 1, 2, 3, 4, 5, 6]),
      },
    });
    return toHabitDto(row, [], utcDay());
  }

  async update(
    userId: string,
    id: string,
    input: UpdateHabitInput,
  ): Promise<Habit> {
    await this.getOwned(userId, id);
    await this.prisma.habit.updateMany({
      where: { id, userId },
      data: { ...input, ...(input.days && { days: sortDays(input.days) }) },
    });
    const row = await this.getOwned(userId, id);
    return toHabitDto(row, await this.doneDays(userId, id), utcDay());
  }

  /** Also deletes its check-ins (the foreign key cascades). */
  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.habit.deleteMany({ where: { id, userId } });
  }

  /** Marks a day done or clears it. Only recent days, never the future. */
  async checkin(
    userId: string,
    id: string,
    input: HabitCheckinInput,
    now = new Date(),
  ): Promise<void> {
    await this.getOwned(userId, id);
    const today = now.toISOString().slice(0, 10);
    // One day of slack either side: the user's day may be ahead of or behind UTC.
    if (
      input.day > addDays(today, 1) ||
      input.day < addDays(today, -(HABIT_EDIT_DAYS + 1))
    ) {
      throw new BadRequestException(
        `You can only change the last ${HABIT_EDIT_DAYS} days.`,
      );
    }
    const day = toDbDay(input.day);
    if (input.done) {
      await this.prisma.habitCheckin.createMany({
        data: [{ habitId: id, userId, day }],
        skipDuplicates: true,
      });
    } else {
      await this.prisma.habitCheckin.deleteMany({
        where: { habitId: id, userId, day },
      });
    }
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.habit.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    const [habits, checkins] = await Promise.all([
      this.prisma.habit.findMany({
        where: { userId },
        orderBy: { createdAt: 'asc' },
      }),
      this.prisma.habitCheckin.findMany({
        where: { userId },
        orderBy: { day: 'asc' },
      }),
    ]);
    return {
      habits: habits.map((h: HabitRow) => ({
        id: h.id,
        name: h.name,
        color: h.color,
        days: sortDays(h.days),
        createdAt: h.createdAt.toISOString(),
      })),
      habitCheckins: checkins.map((c: { habitId: string; day: Date }) => ({
        habitId: c.habitId,
        day: fromDbDay(c.day),
      })),
    };
  }

  private async doneDays(userId: string, habitId: string): Promise<string[]> {
    const today = utcDay();
    const rows: { day: Date }[] = await this.prisma.habitCheckin.findMany({
      where: {
        userId,
        habitId,
        day: {
          gte: toDbDay(addDays(today, -(HABIT_LOOKBACK_DAYS - 1))),
          lte: toDbDay(today),
        },
      },
      select: { day: true },
    });
    return rows.map((r) => fromDbDay(r.day));
  }

  private async getOwned(userId: string, id: string): Promise<HabitRow> {
    const row = await this.prisma.habit.findFirst({ where: { id, userId } });
    if (!row) throw new NotFoundException('Habit not found');
    return row;
  }
}

const utcDay = () => new Date().toISOString().slice(0, 10);
