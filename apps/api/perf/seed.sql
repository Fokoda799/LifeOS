-- Benchmark data: user u0 has 200k transactions, 59 other users have 3k each.
-- Needs the migrations applied to an empty database. Never run this on real data.
\set ON_ERROR_STOP on
-- 60 users: u0 heavy (200k tx), others 3k each
insert into accounts(id,"userId",name,type,currency,"updatedAt")
 select 'a'||u||'_'||i,'u'||u,'acc'||i,'bank','MAD',now() from generate_series(0,59) u, generate_series(0,5) i;
insert into categories(id,"userId",kind,name,icon,color,"updatedAt")
 select 'c'||u||'_'||i,'u'||u,case when i<3 then 'income' else 'expense' end::"CategoryKind",'cat'||i,'x','#fff',now() from generate_series(0,59) u, generate_series(0,19) i;
insert into transactions(id,"userId",type,amount,currency,"accountId","toAccountId","categoryId",date,note,"updatedAt")
 select 't'||u||'_'||n,'u'||u,
  (case when n%10=0 then 'transfer' when n%7=0 then 'income' else 'expense' end)::"TransactionType",
  1+(n*37)%50000,'MAD','a'||u||'_'||(n%6),
  case when n%10=0 then 'a'||u||'_'||((n+1)%6) end,
  case when n%10=0 then null when n%7=0 then 'c'||u||'_'||(n%3) else 'c'||u||'_'||(3+n%17) end,
  date '2023-01-01' + (n%1460), 'note '||md5(n::text), now()
 from generate_series(0,59) u, generate_series(1,3000) n where u<>0;
insert into transactions(id,"userId",type,amount,currency,"accountId","toAccountId","categoryId",date,note,"updatedAt")
 select 'h'||n,'u0',
  (case when n%10=0 then 'transfer' when n%7=0 then 'income' else 'expense' end)::"TransactionType",
  1+(n*37)%50000,'MAD','a0_'||(n%6),
  case when n%10=0 then 'a0_'||((n+1)%6) end,
  case when n%10=0 then null when n%7=0 then 'c0_'||(n%3) else 'c0_'||(3+n%17) end,
  date '2023-01-01' + (n%1460), 'note '||md5(n::text), now()
 from generate_series(1,200000) n;
analyze;
