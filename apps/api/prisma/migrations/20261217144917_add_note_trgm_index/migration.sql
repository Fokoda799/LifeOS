CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE INDEX "transactions_note_idx" ON "transactions" USING GIN ("note" gin_trgm_ops);
