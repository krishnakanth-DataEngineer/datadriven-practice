select
  flag_id , flag_name, created, rollout,
  (select avg(rollout) from feat_flags) as  overall_avg_rollout,
  avg(rollout) over( order by created , flag_id) as running_avg_rollout
from feat_flags 
where rollout is not null
