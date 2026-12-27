CREATE TABLE "training_exercises" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "muscleGroup" TEXT NOT NULL,
  "equipment" TEXT NOT NULL DEFAULT 'other',
  "kind" TEXT NOT NULL DEFAULT 'weight_reps',
  "notes" TEXT,
  "catalogSlug" TEXT,
  "archivedAt" TIMESTAMP(3),
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "training_exercises_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "training_exercises_userId_catalogSlug_key" ON "training_exercises"("userId", "catalogSlug");
CREATE INDEX "training_exercises_userId_archivedAt_idx" ON "training_exercises"("userId", "archivedAt");
