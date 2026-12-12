select 
 event_type,
count(case when dayofweek(event_timestamp) in (7,1) then 1 end) as weekend_count,
count(case when dayofweek(event_timestamp) in (2,3,4,5,6) then 1 end) as weekday_count
from event_data
group by  event_type
order by weekend_count desc
