with agg_costs as (select
  lower(team_name) as team_name,
  sum(amount) as total_amount
from cost_allocs
group by lower(team_name), period ),

rankd as(
select
   team_name,
  row_number() over(partition by team_name order by total_amount desc ) as rnk,
  total_amount as monthly_cost
from agg_costs)

select 
  team_name,
  monthly_cost
  from rankd
  where rnk<=3
