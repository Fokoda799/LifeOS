import { Injectable } from '@nestjs/common';
import {
  PROGRESS_SESSION_LIMIT,
  buildProgress,
  type ExerciseKind,
  type ProgressResponse,
} from '@lifeos/shared';
import { PrismaService } from '../prisma/prisma.service';

@Injectable()
export class ProgressService {
  constructor(private readonly prisma: PrismaService) {}

  async get(userId: string): Promise<ProgressResponse> {
    const [sessions, exercises] = await Promise.all([
      this.prisma.workoutSession.findMany({
        where: { userId },
        orderBy: { startedAt: 'desc' },
        take: PROGRESS_SESSION_LIMIT + 1,
        select: {
          startedAt: true,
          exercises: {
            select: {
              exerciseId: true,
              sets: {
                where: { done: true },
                select: {
                  done: true,
                  reps: true,
                  weightKg: true,
                  durationSeconds: true,
                  distanceMeters: true,
                },
              },
            },
          },
        },
      }),
      this.prisma.exercise.findMany({
        where: { userId },
        select: { id: true, kind: true },
      }),
    ]);
    const truncated = sessions.length > PROGRESS_SESSION_LIMIT;
    const kinds: Record<string, ExerciseKind> = {};
    for (const e of exercises) kinds[e.id] = e.kind as ExerciseKind;
    return {
      exercises: buildProgress(
        sessions.slice(0, PROGRESS_SESSION_LIMIT),
        kinds,
      ),
      truncated,
    };
  }
}
