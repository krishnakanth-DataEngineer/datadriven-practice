with total_costs as(
select 
  region,
  FORMAT(bill_date , 'yyyy-MM') as event_date,
  -amount as amount
from cloud_costs
union
select 
  region,
  period as event_date,
  amount
from cost_allocs),
grouped_total_costs as(
select region, event_date, sum(amount) as amt from total_costs
group by region, event_date)

select region, event_date, amt, 
  coalesce(sum(amt) over(partition by region order by event_date), amt) as running_balance
  from grouped_total_costs
