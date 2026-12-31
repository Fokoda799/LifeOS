CREATE TABLE "training_goals" (
    "userId" TEXT NOT NULL,
    "workoutsPerWeek" INTEGER,
    "footballPerWeek" INTEGER,
    "targetWeightKg" DOUBLE PRECISION,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    CONSTRAINT "training_goals_pkey" PRIMARY KEY ("userId")
);

CREATE TABLE "training_body_entries" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "date" DATE NOT NULL,
    "weightKg" DOUBLE PRECISION NOT NULL,
    "bodyFatPct" DOUBLE PRECISION,
    "waistCm" DOUBLE PRECISION,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,
    CONSTRAINT "training_body_entries_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "training_body_entries_userId_date_key" ON "training_body_entries"("userId", "date");
