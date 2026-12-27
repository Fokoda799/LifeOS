CREATE TABLE "training_sessions" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "notes" TEXT,
  "startedAt" TIMESTAMP(3) NOT NULL,
  "endedAt" TIMESTAMP(3),
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "training_sessions_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "training_sessions_userId_startedAt_idx" ON "training_sessions"("userId", "startedAt");
CREATE INDEX "training_sessions_userId_endedAt_idx" ON "training_sessions"("userId", "endedAt");

CREATE TABLE "training_session_exercises" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "sessionId" TEXT NOT NULL,
  "exerciseId" TEXT NOT NULL,
  "position" INTEGER NOT NULL,
  CONSTRAINT "training_session_exercises_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "training_session_exercises_sessionId_position_idx" ON "training_session_exercises"("sessionId", "position");
CREATE INDEX "training_session_exercises_userId_exerciseId_idx" ON "training_session_exercises"("userId", "exerciseId");

CREATE TABLE "training_sets" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "sessionExerciseId" TEXT NOT NULL,
  "position" INTEGER NOT NULL,
  "reps" INTEGER,
  "weightKg" DOUBLE PRECISION,
  "durationSeconds" INTEGER,
  "distanceMeters" INTEGER,
  "done" BOOLEAN NOT NULL DEFAULT false,
  CONSTRAINT "training_sets_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "training_sets_sessionExerciseId_position_idx" ON "training_sets"("sessionExerciseId", "position");
CREATE INDEX "training_sets_userId_done_idx" ON "training_sets"("userId", "done");

ALTER TABLE "training_session_exercises" ADD CONSTRAINT "training_session_exercises_sessionId_fkey"
  FOREIGN KEY ("sessionId") REFERENCES "training_sessions"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "training_session_exercises" ADD CONSTRAINT "training_session_exercises_exerciseId_fkey"
  FOREIGN KEY ("exerciseId") REFERENCES "training_exercises"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "training_sets" ADD CONSTRAINT "training_sets_sessionExerciseId_fkey"
  FOREIGN KEY ("sessionExerciseId") REFERENCES "training_session_exercises"("id") ON DELETE CASCADE ON UPDATE CASCADE;
  