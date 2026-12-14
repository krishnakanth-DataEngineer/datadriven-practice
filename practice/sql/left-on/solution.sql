select
  flag_name,
  owner,
  case when updated is Null then 'Yes' 
       when enabled = 1 then 'Yes'else 'No' end as still_enabled,
  floor(datediff(date('2026-05-01'), date(created))/365.0) as years_since_creation
from feat_flags
where datediff( date('2026-05-01'), date(created))> 730
order by flag_name, owner, years_since_creation desc, still_enabled
