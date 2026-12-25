CREATE TYPE "TaskStatus" AS ENUM ('todo', 'doing', 'done');
ALTER TABLE "tasks" ADD COLUMN "status" "TaskStatus" NOT NULL DEFAULT 'todo';
UPDATE "tasks" SET "status" = 'done' WHERE "completedAt" IS NOT NULL;
CREATE INDEX "tasks_userId_status_idx" ON "tasks"("userId", "status");