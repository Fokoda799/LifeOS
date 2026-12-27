import {
  PROGRESS_SESSION_LIMIT,
  buildProgress,
  estimateOneRepMax,
  type ProgressSet,
} from '@lifeos/shared';
import { describe, expect, it, vi } from 'vitest';
import { ProgressService } from './progress.service';

const set = (over: Partial<ProgressSet> = {}): ProgressSet => ({
  done: true,
  reps: null,
  weightKg: null,
  durationSeconds: null,
  distanceMeters: null,
  ...over,
});
const day = (d: number) =>
  `2026-12-${String(d).padStart(2, '0')}T10:00:00.000Z`;

describe('estimateOneRepMax', () => {
  it('uses the weight itself for one rep and Epley otherwise', () => {
    expect(estimateOneRepMax(100, 1)).toBe(100);
    expect(estimateOneRepMax(100, 5)).toBe(116.7);
    expect(estimateOneRepMax(0, 5)).toBe(0);
    expect(estimateOneRepMax(100, 0)).toBe(0);
  });
});

describe('buildProgress', () => {
  it('builds weight points and records from done sets only', () => {
    const out = buildProgress(
      [
        {
          startedAt: day(2),
          exercises: [
            {
              exerciseId: 'sq',
              sets: [
                set({ weightKg: 100, reps: 5 }),
                set({ weightKg: 140, reps: 1, done: false }),
              ],
            },
          ],
        },
        {
          startedAt: day(1),
          exercises: [
            { exerciseId: 'sq', sets: [set({ weightKg: 80, reps: 10 })] },
          ],
        },
      ],
      { sq: 'weight_reps' },
    );
    expect(out).toHaveLength(1);
    const sq = out[0]!;
    expect(sq.points.map((p) => p.at)).toEqual([day(1), day(2)]);
    expect(sq.points[1]).toMatchObject({ top: 116.7, total: 500 });
    const rec = Object.fromEntries(sq.records.map((r) => [r.type, r]));
    expect(rec.maxWeight).toMatchObject({ value: 100, reps: 5, at: day(2) });
    expect(rec.est1rm).toMatchObject({ value: 116.7 });
    expect(rec.bestTotal).toMatchObject({ value: 800, at: day(1) });
  });

  it('gives a tie to the earlier session', () => {
    const out = buildProgress(
      [
        {
          startedAt: day(3),
          exercises: [
            { exerciseId: 'b', sets: [set({ weightKg: 60, reps: 8 })] },
          ],
        },
        {
          startedAt: day(1),
          exercises: [
            { exerciseId: 'b', sets: [set({ weightKg: 60, reps: 8 })] },
          ],
        },
      ],
      { b: 'weight_reps' },
    );
    expect(out[0]!.records.find((r) => r.type === 'maxWeight')!.at).toBe(
      day(1),
    );
  });

  it('handles reps and time exercises', () => {
    const out = buildProgress(
      [
        {
          startedAt: day(1),
          exercises: [
            { exerciseId: 'pu', sets: [set({ reps: 12 }), set({ reps: 10 })] },
            { exerciseId: 'pl', sets: [set({ durationSeconds: 60 })] },
          ],
        },
      ],
      { pu: 'reps', pl: 'time' },
    );
    const pu = out.find((e) => e.exerciseId === 'pu')!;
    expect(pu.points[0]).toMatchObject({ top: 12, total: 22 });
    expect(pu.records.map((r) => r.type)).toEqual(['maxReps', 'bestTotal']);
    const pl = out.find((e) => e.exerciseId === 'pl')!;
    expect(pl.records.map((r) => r.type)).toEqual(['maxSeconds', 'bestTotal']);
  });

  it('computes the best pace only from runs of 1 km or more', () => {
    const out = buildProgress(
      [
        {
          startedAt: day(1),
          exercises: [
            {
              exerciseId: 'run',
              sets: [
                set({ distanceMeters: 5000, durationSeconds: 1500 }),
                set({ distanceMeters: 200, durationSeconds: 20 }),
              ],
            },
          ],
        },
      ],
      { run: 'distance_time' },
    );
    const rec = Object.fromEntries(out[0]!.records.map((r) => [r.type, r]));
    expect(rec.bestPace!.value).toBe(300);
    expect(rec.maxDistance!.value).toBe(5000);
  });

  it('skips unknown exercises and empty workouts, newest trained first', () => {
    const out = buildProgress(
      [
        {
          startedAt: day(1),
          exercises: [
            { exerciseId: 'a', sets: [set({ weightKg: 50, reps: 5 })] },
          ],
        },
        {
          startedAt: day(5),
          exercises: [{ exerciseId: 'c', sets: [set({ reps: 5 })] }],
        },
        {
          startedAt: day(6),
          exercises: [
            {
              exerciseId: 'a',
              sets: [set({ done: false, weightKg: 50, reps: 5 })],
            },
            { exerciseId: 'gone', sets: [set({ reps: 5 })] },
          ],
        },
      ],
      { a: 'weight_reps', c: 'reps' },
    );
    expect(out.map((e) => e.exerciseId)).toEqual(['c', 'a']);
    expect(out[1]!.points).toHaveLength(1);
  });
});

describe('ProgressService', () => {
  it('reads kinds and flags truncation', async () => {
    const sessions = Array.from(
      { length: PROGRESS_SESSION_LIMIT + 1 },
      (_, i) => ({
        startedAt: new Date(Date.UTC(2026, 0, 1, 0, i)),
        exercises: [{ exerciseId: 'x', sets: [set({ reps: 5 })] }],
      }),
    );
    const prisma = {
      workoutSession: { findMany: vi.fn().mockResolvedValue(sessions) },
      exercise: {
        findMany: vi.fn().mockResolvedValue([{ id: 'x', kind: 'reps' }]),
      },
    };
    const res = await new ProgressService(prisma as never).get('u1');
    expect(res.truncated).toBe(true);
    expect(res.exercises[0]!.points).toHaveLength(PROGRESS_SESSION_LIMIT);
    expect(prisma.workoutSession.findMany).toHaveBeenCalledWith(
      expect.objectContaining({
        where: { userId: 'u1' },
        take: PROGRESS_SESSION_LIMIT + 1,
      }),
    );
  });
});
