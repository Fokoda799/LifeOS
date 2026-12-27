import {
  ConflictException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import {
  MAX_SESSIONS_PER_USER,
  MAX_SESSION_EXERCISES,
  MAX_SETS_PER_EXERCISE,
  SESSIONS_LIST_LIMIT,
  type AddSessionExerciseInput,
  type CreateSetInput,
  type Session,
  type SessionSummary,
  type SessionsResponse,
  type StartSessionInput,
  type UpdateSessionInput,
  type UpdateSetInput,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

type SetRow = {
  id: string;
  position: number;
  reps: number | null;
  weightKg: number | null;
  durationSeconds: number | null;
  distanceMeters: number | null;
  done: boolean;
};
type ExerciseRow = {
  id: string;
  exerciseId: string;
  position: number;
  sets: SetRow[];
};
type SessionRow = {
  id: string;
  name: string;
  notes: string | null;
  startedAt: Date;
  endedAt: Date | null;
  exercises: ExerciseRow[];
};

const DETAIL = {
  exercises: {
    orderBy: { position: 'asc' as const },
    include: { sets: { orderBy: { position: 'asc' as const } } },
  },
};

export function toSessionDto(row: SessionRow): Session {
  return {
    id: row.id,
    name: row.name,
    notes: row.notes,
    startedAt: row.startedAt.toISOString(),
    endedAt: row.endedAt ? row.endedAt.toISOString() : null,
    exercises: [...row.exercises]
      .sort((a, b) => a.position - b.position)
      .map((e) => ({
        id: e.id,
        exerciseId: e.exerciseId,
        position: e.position,
        sets: [...e.sets]
          .sort((a, b) => a.position - b.position)
          .map((s) => ({
            id: s.id,
            position: s.position,
            reps: s.reps,
            weightKg: s.weightKg,
            durationSeconds: s.durationSeconds,
            distanceMeters: s.distanceMeters,
            done: s.done,
          })),
      })),
  };
}

export function toSummary(row: {
  id: string;
  name: string;
  startedAt: Date;
  endedAt: Date | null;
  exercises: {
    sets: { done: boolean; reps: number | null; weightKg: number | null }[];
  }[];
}): SessionSummary {
  let doneSets = 0;
  let volume = 0;
  for (const e of row.exercises) {
    for (const s of e.sets) {
      if (!s.done) continue;
      doneSets += 1;
      volume += (s.weightKg ?? 0) * (s.reps ?? 0);
    }
  }
  return {
    id: row.id,
    name: row.name,
    startedAt: row.startedAt.toISOString(),
    endedAt: row.endedAt ? row.endedAt.toISOString() : null,
    exerciseCount: row.exercises.length,
    doneSets,
    volumeKg: Math.round(volume * 10) / 10,
  };
}

@Injectable()
export class SessionsService {
  constructor(private readonly prisma: PrismaService) {}

  async list(userId: string): Promise<SessionsResponse> {
    const rows = await this.prisma.workoutSession.findMany({
      where: { userId },
      orderBy: { startedAt: 'desc' },
      take: SESSIONS_LIST_LIMIT + 1,
      select: {
        id: true,
        name: true,
        startedAt: true,
        endedAt: true,
        exercises: {
          select: {
            sets: { select: { done: true, reps: true, weightKg: true } },
          },
        },
      },
    });
    return {
      sessions: rows.slice(0, SESSIONS_LIST_LIMIT).map(toSummary),
      truncated: rows.length > SESSIONS_LIST_LIMIT,
    };
  }

  async get(userId: string, id: string): Promise<Session> {
    return toSessionDto(await this.getOwned(userId, id));
  }

  /** The workout in progress, if any. */
  async active(userId: string): Promise<Session | null> {
    const row = await this.prisma.workoutSession.findFirst({
      where: { userId, endedAt: null },
      orderBy: { startedAt: 'desc' },
      include: DETAIL,
    });
    return row ? toSessionDto(row) : null;
  }

  async start(userId: string, input: StartSessionInput): Promise<Session> {
    const active = await this.prisma.workoutSession.count({
      where: { userId, endedAt: null },
    });
    if (active > 0) {
      throw new ConflictException('You already have a workout in progress.');
    }
    const count = await this.prisma.workoutSession.count({ where: { userId } });
    if (count >= MAX_SESSIONS_PER_USER) {
      throw new ConflictException(
        `You can keep up to ${MAX_SESSIONS_PER_USER} workouts in your history.`,
      );
    }

    let name = input.name ?? 'Workout';
    let exercises: {
      userId: string;
      exerciseId: string;
      position: number;
      sets: { create: SetCreate[] };
    }[] = [];

    if (input.templateId) {
      const template = await this.prisma.workoutTemplate.findFirst({
        where: { id: input.templateId, userId },
        include: { items: { orderBy: { position: 'asc' } } },
      });
      if (!template) throw new NotFoundException('Workout not found');
      name = input.name ?? template.name;
      exercises = template.items.map(
        (
          item: {
            exerciseId: string;
            sets: number;
            reps: number | null;
            weightKg: number | null;
            durationSeconds: number | null;
          },
          position: number,
        ) => ({
          userId,
          exerciseId: item.exerciseId,
          position,
          sets: {
            create: Array.from({ length: item.sets }, (_, setPos) => ({
              userId,
              position: setPos,
              reps: item.reps,
              weightKg: item.weightKg,
              durationSeconds: item.durationSeconds,
              distanceMeters: null,
              done: false,
            })),
          },
        }),
      );
    }

    const row = await this.prisma.workoutSession.create({
      data: {
        userId,
        name,
        startedAt: new Date(),
        ...(exercises.length > 0 && { exercises: { create: exercises } }),
      },
      include: DETAIL,
    });
    return toSessionDto(row);
  }

  async update(
    userId: string,
    id: string,
    input: UpdateSessionInput,
  ): Promise<Session> {
    const existing = await this.getOwned(userId, id);
    const { finished, notes, ...rest } = input;
    await this.prisma.workoutSession.updateMany({
      where: { id, userId },
      data: {
        ...rest,
        ...(notes !== undefined && { notes: notes || null }),
        // Finishing twice keeps the first end time.
        ...(finished !== undefined && {
          endedAt: finished ? (existing.endedAt ?? new Date()) : null,
        }),
      },
    });
    return this.get(userId, id);
  }

  async remove(userId: string, id: string): Promise<void> {
    await this.getOwned(userId, id);
    // Exercises and sets go with it (the foreign keys cascade).
    await this.prisma.workoutSession.deleteMany({ where: { id, userId } });
  }

  async addExercise(
    userId: string,
    id: string,
    input: AddSessionExerciseInput,
  ): Promise<Session> {
    const session = await this.getOwned(userId, id);
    if (session.exercises.length >= MAX_SESSION_EXERCISES) {
      throw new ConflictException(
        `A workout can have up to ${MAX_SESSION_EXERCISES} exercises.`,
      );
    }
    const owned = await this.prisma.exercise.count({
      where: { id: input.exerciseId, userId },
    });
    if (owned === 0) throw new NotFoundException('Exercise not found');
    const position =
      session.exercises.reduce((max, e) => Math.max(max, e.position), -1) + 1;
    await this.prisma.sessionExercise.create({
      data: { userId, sessionId: id, exerciseId: input.exerciseId, position },
    });
    return this.get(userId, id);
  }

  async removeExercise(
    userId: string,
    id: string,
    sessionExerciseId: string,
  ): Promise<Session> {
    await this.getOwned(userId, id);
    const { count } = await this.prisma.sessionExercise.deleteMany({
      where: { id: sessionExerciseId, sessionId: id, userId },
    });
    if (count === 0) throw new NotFoundException('Exercise not found');
    return this.get(userId, id);
  }

  async addSet(
    userId: string,
    id: string,
    sessionExerciseId: string,
    input: CreateSetInput,
  ): Promise<Session> {
    const session = await this.getOwned(userId, id);
    const exercise = session.exercises.find((e) => e.id === sessionExerciseId);
    if (!exercise) throw new NotFoundException('Exercise not found');
    if (exercise.sets.length >= MAX_SETS_PER_EXERCISE) {
      throw new ConflictException(
        `An exercise can have up to ${MAX_SETS_PER_EXERCISE} sets.`,
      );
    }
    const position =
      exercise.sets.reduce((max, s) => Math.max(max, s.position), -1) + 1;
    await this.prisma.sessionSet.create({
      data: {
        userId,
        sessionExerciseId,
        position,
        reps: input.reps ?? null,
        weightKg: input.weightKg ?? null,
        durationSeconds: input.durationSeconds ?? null,
        distanceMeters: input.distanceMeters ?? null,
        done: input.done ?? false,
      },
    });
    return this.get(userId, id);
  }

  async updateSet(
    userId: string,
    id: string,
    setId: string,
    input: UpdateSetInput,
  ): Promise<Session> {
    await this.getOwned(userId, id);
    const { count } = await this.prisma.sessionSet.updateMany({
      where: { id: setId, userId, sessionExercise: { sessionId: id } },
      data: input,
    });
    if (count === 0) throw new NotFoundException('Set not found');
    return this.get(userId, id);
  }

  async removeSet(userId: string, id: string, setId: string): Promise<Session> {
    await this.getOwned(userId, id);
    const { count } = await this.prisma.sessionSet.deleteMany({
      where: { id: setId, userId, sessionExercise: { sessionId: id } },
    });
    if (count === 0) throw new NotFoundException('Set not found');
    return this.get(userId, id);
  }

  async removeAllForUser(userId: string): Promise<void> {
    await this.prisma.workoutSession.deleteMany({ where: { userId } });
  }

  async exportAll(userId: string) {
    const rows: SessionRow[] = await this.prisma.workoutSession.findMany({
      where: { userId },
      orderBy: { startedAt: 'asc' },
      include: DETAIL,
    });
    return { sessions: rows.map(toSessionDto) };
  }

  private async getOwned(userId: string, id: string): Promise<SessionRow> {
    const row = await this.prisma.workoutSession.findFirst({
      where: { id, userId },
      include: DETAIL,
    });
    if (!row) throw new NotFoundException('Workout not found');
    return row;
  }
}

type SetCreate = {
  userId: string;
  position: number;
  reps: number | null;
  weightKg: number | null;
  durationSeconds: number | null;
  distanceMeters: number | null;
  done: boolean;
};
