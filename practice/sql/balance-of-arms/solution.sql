select
  exp_name,
  count( distinct case when lower(variant) ='control' then user_id end) as control_users,
  count(distinct case when lower(variant) !='control' then user_id end) as treatment_users,
  
  case when (
  count( distinct case when lower(variant) ='control' then user_id end)
  !=
  count( distinct case when lower(variant) ='holdout' then user_id end)
  ) then 
  (
   cast(
      count(distinct case when lower(variant) !='control' then user_id end
      ) as decimal(5,3)
      )
   /
  cast(
      count( distinct case when lower(variant) ='control' then user_id end
      ) as decimal(5,3)
      )
  ) else Null end as treatment_to_control_ratio
from experiments
group by exp_name
