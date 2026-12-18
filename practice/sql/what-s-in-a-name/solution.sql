select
  lower(substring(trim(username), 1,1)) as initial,
  count(*) as user_count,
  (cast (count(*) as decimal(5,2)) 
   /cast((select count(*) from users) as decimal(5,2))) * 100 as pct
from users 
group by lower(substring(trim(username), 1,1))
order by user_count desc
