import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_TEMPLATES_PER_USER,
  type CreateTemplateInput,
  type TemplateItemInput,
  type UpdateTemplateInput,
  type WorkoutTemplate,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

type ItemRow = {
  id: string;
  exerciseId: string;
  position: number;
  sets: number;
  reps: number | null;
  weightKg: number | null;
  durationSeconds: number | null;
};
type Row = {
  id: string;
  name: string;
  notes: string | null;
  createdAt: Date;
  items: ItemRow[];
};

const WITH_ITEMS = { items: { orderBy: { position: 'asc' as const } } };

export function toTemplateDto(row: Row): WorkoutTemplate {
  return {
    id: row.id,
    name: row.name,
    notes: row.notes,
    items: [...row.items]
      .sort((a, b) => a.position - b.position)
      .map((i) => ({
        id: i.id,
        exerciseId: i.exerciseId,
        sets: i.sets,
        reps: i.reps,
        weightKg: i.weightKg,
        durationSeconds: i.durationSeconds,
      })),
    createdAt: row.createdAt.toISOString(),
  };
}

const itemData = (items: TemplateItemInput[]) =>
  items.map((i, position) => ({
    exerciseId: i.exerciseId,
    position,
    sets: i.sets,
    reps: i.reps ?? null,
    weightKg: i.weightKg ?? null,
    durationSeconds: i.durationSeconds ?? null,
  }));

@Injectable()
export class TemplatesService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<WorkoutTemplate[]> {
    const rows: Row[] = await this.prisma.workoutTemplate.findMany({
      where: { userId },
      orderBy: { name: 'asc' },
      include: WITH_ITEMS,
      take: MAX_TEMPLATES_PER_USER,
    });
    return rows.map(toTemplateDto);
  }

  async create(
    userId: string,
    input: CreateTemplateInput,
  ): Promise<WorkoutTemplate> {
    const count = await this.prisma.workoutTemplate.count({
      where: { userId },
    });
    if (count >= MAX_TEMPLATES_PER_USER) {
      throw new ConflictException(
        `You can have up to ${MAX_TEMPLATES_PER_USER} workouts.`,
      );
    }
    await this.assertExercises(userId, input.items);
    const row = await this.prisma.workoutTemplate.create({
      data: {
        userId,
        name: input.name,
        notes: input.notes || null,
        items: { create: itemData(input.items) },
      },
      include: WITH_ITEMS,
    });
    return toTemplateDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateTemplateInput,
  ): Promise<WorkoutTemplate> {
    await this.getOwned(userId, id);
    const { items, notes, ...rest } = input;
    if (items) await this.assertExercises(userId, items);
    const data = {
      ...rest,
      ...(notes !== undefined && { notes: notes || null }),
    };
    if (items) {
      await this.prisma.$transaction([
        this.prisma.workoutTemplate.updateMany({ where: { id, userId }, data }),
        this.prisma.workoutTemplateItem.deleteMany({
          where: { templateId: id },
        }),
        this.prisma.workoutTemplateItem.createMany({
          data: itemData(items).map((i) => ({ ...i, templateId: id })),
        }),
      ]);
    } else {
      await this.prisma.workoutTemplate.updateMany({
        where: { id, userId },
        data,
      });
    }
    return toTemplateDto(await this.getOwned(userId, id));
  }

  /** The items go with it (the foreign key cascades). */
  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    await this.prisma.workoutTemplate.deleteMany({ where: { id, userId } });
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.workoutTemplate.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    return { templates: await this.list(userId) };
  }

  /** Only the user's own exercises can go in a workout. */
  private async assertExercises(userId: string, items: TemplateItemInput[]) {
    const ids = [...new Set(items.map((i) => i.exerciseId))];
    const found = await this.prisma.exercise.count({
      where: { id: { in: ids }, userId },
    });
    if (found !== ids.length) throw new NotFoundException('Exercise not found');
  }

  private async getOwned(userId: string, id: string): Promise<Row> {
    const row = await this.prisma.workoutTemplate.findFirst({
      where: { id, userId },
      include: WITH_ITEMS,
    });
    if (!row) throw new NotFoundException('Workout not found');
    return row;
  }
}
