import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  BODY_LIST_LIMIT,
  MAX_BODY_ENTRIES_PER_USER,
  type BodyEntry,
  type BodyResponse,
  type SaveBodyEntryInput,
  type TrainingGoals,
  type UpdateTrainingGoalsInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { fromDbDay, toDbDay } from '../tasks/tasks.mapper';

type Row = {
  id: string;
  date: Date;
  weightKg: number;
  bodyFatPct: number | null;
  waistCm: number | null;
  createdAt: Date;
};

export function toBodyDto(row: Row): BodyEntry {
  return {
    id: row.id,
    date: fromDbDay(row.date),
    weightKg: row.weightKg,
    bodyFatPct: row.bodyFatPct,
    waistCm: row.waistCm,
    createdAt: row.createdAt.toISOString(),
  };
}

type GoalsRow = {
  workoutsPerWeek: number | null;
  footballPerWeek: number | null;
  targetWeightKg: number | null;
};

const toGoals = (row: GoalsRow | null): TrainingGoals => ({
  workoutsPerWeek: row?.workoutsPerWeek ?? null,
  footballPerWeek: row?.footballPerWeek ?? null,
  targetWeightKg: row?.targetWeightKg ?? null,
});

@Injectable()
export class BodyService {
  constructor(private readonly prisma: PrismaService) {}

  async getGoals(userId: string): Promise<TrainingGoals> {
    return toGoals(
      await this.prisma.trainingGoals.findUnique({ where: { userId } }),
    );
  }

  async saveGoals(
    userId: string,
    input: UpdateTrainingGoalsInput,
  ): Promise<TrainingGoals> {
    const data = {
      workoutsPerWeek: input.workoutsPerWeek,
      footballPerWeek: input.footballPerWeek,
      targetWeightKg: input.targetWeightKg,
    };
    return toGoals(
      await this.prisma.trainingGoals.upsert({
        where: { userId },
        create: { userId, ...data },
        update: data,
      }),
    );
  }

  async list(userId: string): Promise<BodyResponse> {
    const rows: Row[] = await this.prisma.bodyEntry.findMany({
      where: { userId },
      orderBy: { date: 'desc' },
      take: BODY_LIST_LIMIT + 1,
    });
    return {
      entries: rows.slice(0, BODY_LIST_LIMIT).map(toBodyDto),
      truncated: rows.length > BODY_LIST_LIMIT,
    };
  }

  /** One entry per day: an existing entry for that date is replaced. */
  async save(userId: string, input: SaveBodyEntryInput): Promise<BodyEntry> {
    const date = toDbDay(input.date);
    const existing = await this.prisma.bodyEntry.findFirst({
      where: { userId, date },
      select: { id: true },
    });
    if (!existing) {
      const count = await this.prisma.bodyEntry.count({ where: { userId } });
      if (count >= MAX_BODY_ENTRIES_PER_USER) {
        throw new ConflictException(
          `You can keep up to ${MAX_BODY_ENTRIES_PER_USER} body entries.`,
        );
      }
    }
    const data = {
      weightKg: input.weightKg,
      bodyFatPct: input.bodyFatPct ?? null,
      waistCm: input.waistCm ?? null,
    };
    const row = await this.prisma.bodyEntry.upsert({
      where: { userId_date: { userId, date } },
      create: { userId, date, ...data },
      update: data,
    });
    return toBodyDto(row);
  }

  async remove(userId: string, id: string): Promise<void> {
    const row = await this.prisma.bodyEntry.findFirst({
      where: { id, userId },
      select: { id: true },
    });
    if (!row) throw new NotFoundException('Entry not found');
    await this.prisma.bodyEntry.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.bodyEntry.deleteMany({ where: { userId } });
    await this.prisma.trainingGoals.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    const [rows, goals]: [Row[], GoalsRow | null] = await Promise.all([
      this.prisma.bodyEntry.findMany({
        where: { userId },
        orderBy: { date: 'asc' },
      }),
      this.prisma.trainingGoals.findUnique({ where: { userId } }),
    ]);
    return { bodyEntries: rows.map(toBodyDto), trainingGoals: toGoals(goals) };
  }
}
