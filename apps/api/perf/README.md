# Query benchmark

Checks that the hot Money queries use indexes when one user has a lot of data.

```bash
createdb -h localhost -p 5431 -U lifeos lifeos_perf
for m in prisma/migrations/*/migration.sql; do psql -h localhost -p 5431 -U lifeos lifeos_perf -f $m; done
psql -h localhost -p 5431 -U lifeos lifeos_perf -f perf/seed.sql
psql -h localhost -p 5431 -U lifeos lifeos_perf -f perf/explain.sql
dropdb -h localhost -p 5431 -U lifeos lifeos_perf
```

Reference results with 200k transactions for one user (Postgres 16):

| Query                               | Plan                 | Time    |
| ----------------------------------- | -------------------- | ------- |
| Transactions page, any filter       | `userId, date` index | < 1 ms  |
| Spending of one month               | bitmap on that index | ~1 ms   |
| Monthly report, 24 months           | bitmap on that index | ~20 ms  |
| Account balances (all transactions) | scan and aggregate   | ~35 ms  |
| Note search (with trigram index)    | GIN on `note`        | ~6 ms   |
| Note search (without it)            | parallel seq scan    | ~100 ms |

A heavy real user has about 10k transactions, so these are far above real load. Balances stay computed (see AGENTS.md), so that query grows with the number of transactions; covering indexes did not change it.
