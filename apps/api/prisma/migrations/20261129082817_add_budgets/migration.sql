-- CreateTable
CREATE TABLE "budgets" (
    "id" TEXT NOT NULL,
    "userId" TEXT NOT NULL,
    "categoryId" TEXT,
    "scopeKey" TEXT NOT NULL,
    "currency" TEXT NOT NULL,
    "amount" BIGINT NOT NULL,
    "startsOn" DATE NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "budgets_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "budgets_userId_startsOn_idx" ON "budgets"("userId", "startsOn");

-- CreateIndex
CREATE UNIQUE INDEX "budgets_userId_scopeKey_currency_startsOn_key" ON "budgets"("userId", "scopeKey", "currency", "startsOn");

-- AddForeignKey
ALTER TABLE "budgets" ADD CONSTRAINT "budgets_categoryId_fkey" FOREIGN KEY ("categoryId") REFERENCES "categories"("id") ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE "budgets" ADD CONSTRAINT "budgets_amount_not_negative" CHECK ("amount" >= 0);
ALTER TABLE "budgets" ADD CONSTRAINT "budgets_first_of_month" CHECK (EXTRACT(DAY FROM "startsOn") = 1);
ALTER TABLE "budgets" ADD CONSTRAINT "budgets_scope" CHECK (
  ("categoryId" IS NULL AND "scopeKey" = 'overall')
  OR ("categoryId" IS NOT NULL AND "scopeKey" = "categoryId")
);
