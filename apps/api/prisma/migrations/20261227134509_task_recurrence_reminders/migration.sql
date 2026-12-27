CREATE TYPE "TaskRecurrence" AS ENUM ('daily', 'weekdays', 'weekly', 'monthly');
ALTER TABLE "tasks" ADD COLUMN "recurrence" "TaskRecurrence";
CREATE TABLE "task_settings" (
  "userId" TEXT NOT NULL,
  "emailReminders" BOOLEAN NOT NULL DEFAULT false,
  "lastReminderOn" DATE,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "task_settings_pkey" PRIMARY KEY ("userId")
);
