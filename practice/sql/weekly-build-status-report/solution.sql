with status_table as (
select
  cast(
  date_add('day' ,
  -(day_of_week(built_at))%7,
  built_at
  ) as date) as week_start,
  status
from ci_builds
where status in ('success','failed', 'canceled') and year(built_at)='2026'),

aggri as (select 
  week_start,
  status,
  count(*) as status_count
from status_table
group by week_start, status)

select
week_start,
SUM(CASE WHEN status = 'success' THEN status_count ELSE 0 END) AS success_count,
SUM(CASE WHEN status = 'failed' THEN status_count ELSE 0 END) AS failed_count,
SUM(CASE WHEN status = 'canceled' THEN status_count ELSE 0 END) AS cancelled_count
from aggri
group by week_start
order by week_start
