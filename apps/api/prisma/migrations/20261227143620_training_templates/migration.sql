CREATE TABLE "training_templates" (
  "id" TEXT NOT NULL,
  "userId" TEXT NOT NULL,
  "name" TEXT NOT NULL,
  "notes" TEXT,
  "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  "updatedAt" TIMESTAMP(3) NOT NULL,
  CONSTRAINT "training_templates_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "training_templates_userId_idx" ON "training_templates"("userId");
CREATE TABLE "training_template_items" (
  "id" TEXT NOT NULL,
  "templateId" TEXT NOT NULL,
  "exerciseId" TEXT NOT NULL,
  "position" INTEGER NOT NULL,
  "sets" INTEGER NOT NULL,
  "reps" INTEGER,
  "weightKg" DOUBLE PRECISION,
  "durationSeconds" INTEGER,
  CONSTRAINT "training_template_items_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "training_template_items_templateId_position_idx" ON "training_template_items"("templateId", "position");
CREATE INDEX "training_template_items_exerciseId_idx" ON "training_template_items"("exerciseId");
ALTER TABLE "training_template_items" ADD CONSTRAINT "training_template_items_templateId_fkey"
  FOREIGN KEY ("templateId") REFERENCES "training_templates"("id") ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE "training_template_items" ADD CONSTRAINT "training_template_items_exerciseId_fkey"
  FOREIGN KEY ("exerciseId") REFERENCES "training_exercises"("id") ON DELETE CASCADE ON UPDATE CASCADE;
