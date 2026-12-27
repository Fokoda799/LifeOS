import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  EXERCISE_CATALOG,
  MAX_EXERCISES_PER_USER,
  type AddCatalogExercisesInput,
  type CreateExerciseInput,
  type Exercise,
  type UpdateExerciseInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

type Row = {
  id: string;
  name: string;
  muscleGroup: string;
  equipment: string;
  kind: string;
  notes: string | null;
  catalogSlug: string | null;
  archivedAt: Date | null;
  createdAt: Date;
};

export function toExerciseDto(row: Row): Exercise {
  return {
    id: row.id,
    name: row.name,
    muscleGroup: row.muscleGroup as Exercise['muscleGroup'],
    equipment: row.equipment as Exercise['equipment'],
    kind: row.kind as Exercise['kind'],
    notes: row.notes,
    catalogSlug: row.catalogSlug,
    archivedAt: row.archivedAt ? row.archivedAt.toISOString() : null,
    createdAt: row.createdAt.toISOString(),
  };
}

@Injectable()
export class ExercisesService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<Exercise[]> {
    const rows: Row[] = await this.prisma.exercise.findMany({
      where: { userId },
      orderBy: { name: 'asc' },
      take: MAX_EXERCISES_PER_USER,
    });
    return rows.map(toExerciseDto);
  }

  async create(userId: string, input: CreateExerciseInput): Promise<Exercise> {
    await this.assertRoom(userId, 1);
    const row = await this.prisma.exercise.create({
      data: {
        userId,
        name: input.name,
        muscleGroup: input.muscleGroup,
        equipment: input.equipment ?? 'other',
        kind: input.kind ?? 'weight_reps',
        notes: input.notes || null,
      },
    });
    return toExerciseDto(row);
  }

  /** Starter exercises the user does not have yet. Asking for one twice is harmless. */
  async addFromCatalog(
    userId: string,
    input: AddCatalogExercisesInput,
  ): Promise<Exercise[]> {
    const have: { catalogSlug: string | null }[] =
      await this.prisma.exercise.findMany({
        where: { userId, catalogSlug: { not: null } },
        select: { catalogSlug: true },
      });
    const owned = new Set(have.map((h) => h.catalogSlug));
    const wanted = new Map<string, string>();
    for (const item of input.items) {
      if (!owned.has(item.slug) && !wanted.has(item.slug)) {
        wanted.set(item.slug, item.name);
      }
    }
    if (wanted.size === 0) return [];
    await this.assertRoom(userId, wanted.size);

    const data = [...wanted].map(([slug, name]) => {
      const base = EXERCISE_CATALOG.find((e) => e.slug === slug)!;
      return {
        userId,
        name,
        catalogSlug: slug,
        muscleGroup: base.muscleGroup,
        equipment: base.equipment,
        kind: base.kind,
      };
    });
    await this.prisma.exercise.createMany({ data, skipDuplicates: true });
    const rows: Row[] = await this.prisma.exercise.findMany({
      where: { userId, catalogSlug: { in: [...wanted.keys()] } },
      orderBy: { name: 'asc' },
    });
    return rows.map(toExerciseDto);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateExerciseInput,
  ): Promise<Exercise> {
    const existing = await this.getOwned(userId, id);
    const { archived, notes, ...rest } = input;
    await this.prisma.exercise.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(notes !== undefined && { notes: notes || null }),
        // Archiving twice keeps the first time.
        ...(archived !== undefined && {
          archivedAt: archived ? (existing.archivedAt ?? new Date()) : null,
        }),
      },
    });
    return toExerciseDto(await this.getOwned(userId, id));
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.exercise.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    return {
      exercises: await this.list(userId),
    };
  }

  private async assertRoom(userId: string, adding: number) {
    const count = await this.prisma.exercise.count({ where: { userId } });
    if (count + adding > MAX_EXERCISES_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_EXERCISES_PER_USER} exercises.`,
      );
    }
  }

  private async getOwned(userId: string, id: string): Promise<Row> {
    const row = await this.prisma.exercise.findFirst({ where: { id, userId } });
    if (!row) throw new NotFoundException('Exercise not found');
    return row;
  }
}
