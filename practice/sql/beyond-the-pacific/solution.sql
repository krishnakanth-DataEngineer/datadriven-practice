with ap_services as (
select
  distinct svc_name from cloud_costs
  where region like  '%ap%')

select 
c.svc_name,
max(c.amount) as max_amount
from cloud_costs c
left join ap_services a
on c.svc_name = a.svc_name
where a.svc_name is null and lower(c.provider) in ('aws','gcp')
group by c.svc_name
having avg(c.amount)>=800
