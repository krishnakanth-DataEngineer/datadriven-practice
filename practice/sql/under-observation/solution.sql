with svc_health_dedup as (
  select  distinct svc_name
  from svc_health 
),

diff as (
select
  d.svc_name,
  sum( case when year(d.deploy_at) = 2026 then 1 end )-
sum( case when year(d.deploy_at) = 2025 then 1 end ) as deploy_growth,
  row_number() over(order by 
    sum( case when year(d.deploy_at) = 2026 then 1 end )-
    sum( case when year(d.deploy_at) = 2025 then 1 end ) desc ) as rnk
from deploy_logs d
join svc_health_dedup  s
on  d.svc_name = s.svc_name
group by d.svc_name)

select 
  svc_name, deploy_growth
  from diff where rnk=1
