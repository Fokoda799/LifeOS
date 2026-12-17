\echo ==Q1 list first page
explain (analyze,buffers,costs off,timing off,summary on) select * from transactions where "userId"='u0' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==Q1b list page 2 via date window (cursor)
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and date<='2024-06-01' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==Q2 account filter
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and ("accountId"='a0_3' or "toAccountId"='a0_3') order by date desc,"createdAt" desc,id desc limit 101;
\echo ==Q3 category filter
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and "categoryId"='c0_5' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==Q4 type filter
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and type='income' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==Q5 month spending
explain (analyze,costs off,timing off,summary on) select "categoryId",currency,sum(amount) from transactions where "userId"='u0' and type='expense' and date>='2026-01-01' and date<'2026-02-01' group by 1,2;
\echo ==Q6 monthly report 24m
explain (analyze,costs off,timing off,summary on) select date,currency,type,sum(amount) from transactions where "userId"='u0' and type in ('income','expense') and date>='2025-01-01' and date<'2027-01-01' group by 1,2,3;
\echo ==Q7 account deltas
explain (analyze,costs off,timing off,summary on) select "accountId",type,sum(amount) from transactions where "userId"='u0' and "accountId" in ('a0_0','a0_1','a0_2','a0_3','a0_4','a0_5') group by 1,2;
explain (analyze,costs off,timing off,summary on) select "toAccountId",sum(amount) from transactions where "userId"='u0' and "toAccountId" in ('a0_0','a0_1','a0_2','a0_3','a0_4','a0_5') group by 1;
\echo ==Q8 note search
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and note ilike '%abc%' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==R1 rare category list
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and "categoryId"='c0_rare' order by date desc,"createdAt" desc,id desc limit 101;
\echo ==R2 rare account+type
explain (analyze,costs off,timing off,summary on) select * from transactions where "userId"='u0' and type='transfer' and "accountId"='a0_2' order by date desc,"createdAt" desc,id desc limit 101;
