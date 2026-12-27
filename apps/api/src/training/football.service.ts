import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  FOOTBALL_LIST_LIMIT,
  MAX_FOOTBALL_ENTRIES_PER_USER,
  type CreateFootballInput,
  type FootballEntry,
  type FootballResponse,
  type UpdateFootballInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';
import { fromDbDay, toDbDay } from '../tasks/tasks.mapper';

type Row = {
  id: string;
  date: Date;
  kind: string;
  durationMinutes: number;
  intensity: number;
  distanceKm: number | null;
  notes: string | null;
  createdAt: Date;
};

export function toFootballDto(row: Row): FootballEntry {
  return {
    id: row.id,
    date: fromDbDay(row.date),
    kind: row.kind as FootballEntry['kind'],
    durationMinutes: row.durationMinutes,
    intensity: row.intensity,
    distanceKm: row.distanceKm,
    notes: row.notes,
    load: row.durationMinutes * row.intensity,
    createdAt: row.createdAt.toISOString(),
  };
}

@Injectable()
export class FootballService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<FootballResponse> {
    const rows: Row[] = await this.prisma.footballEntry.findMany({
      where: { userId },
      orderBy: [{ date: 'desc' }, { createdAt: 'desc' }],
      take: FOOTBALL_LIST_LIMIT + 1,
    });
    return {
      entries: rows.slice(0, FOOTBALL_LIST_LIMIT).map(toFootballDto),
      truncated: rows.length > FOOTBALL_LIST_LIMIT,
    };
  }

  async create(
    userId: string,
    input: CreateFootballInput,
  ): Promise<FootballEntry> {
    const count = await this.prisma.footballEntry.count({ where: { userId } });
    if (count >= MAX_FOOTBALL_ENTRIES_PER_USER) {
      throw new ConflictException(
        `You can keep up to ${MAX_FOOTBALL_ENTRIES_PER_USER} football entries.`,
      );
    }
    const row = await this.prisma.footballEntry.create({
      data: {
        userId,
        date: toDbDay(input.date),
        kind: input.kind,
        durationMinutes: input.durationMinutes,
        intensity: input.intensity,
        distanceKm: input.distanceKm ?? null,
        notes: input.notes || null,
      },
    });
    return toFootballDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateFootballInput,
  ): Promise<FootballEntry> {
    await this.getOwned(userId, id);
    const { date, notes, ...rest } = input;
    await this.prisma.footballEntry.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(date !== undefined && { date: toDbDay(date) }),
        ...(notes !== undefined && { notes: notes || null }),
      },
    });
    return toFootballDto(await this.getOwned(userId, id));
  }

  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.footballEntry.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.footballEntry.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    const rows: Row[] = await this.prisma.footballEntry.findMany({
      where: { userId },
      orderBy: { date: 'asc' },
    });
    return { footballEntries: rows.map(toFootballDto) };
  }

  private async getOwned(userId: string, id: string): Promise<Row> {
    const row = await this.prisma.footballEntry.findFirst({
      where: { id, userId },
    });
    if (!row) throw new NotFoundException('Entry not found');
    return row;
  }
}
