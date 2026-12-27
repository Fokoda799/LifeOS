CREATE TABLE "habits" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "color" TEXT NOT NULL DEFAULT 'green',
  "days" INTEGER[],
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "habits_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "habits_userId_idx" ON "habits"("userId");
CREATE TABLE "habit_checkins" (
  "habitId" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "day" DATE NOT NULL,
  CONSTRAINT "habit_checkins_pkey" PRIMARY KEY ("habitId", "day")
);
CREATE INDEX "habit_checkins_userId_day_idx" ON "habit_checkins"("userId", "day");
ALTER TABLE "habit_checkins" ADD CONSTRAINT "habit_checkins_habitId_fkey"
  FOREIGN KEY ("habitId") REFERENCES "habits"("id") ON DELETE CASCADE ON UPDATE CASCADE;
