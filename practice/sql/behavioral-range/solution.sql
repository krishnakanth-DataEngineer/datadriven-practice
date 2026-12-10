select
u.user_id,
coalesce(count(distinct e.event_type), 0) as event_type_count
from event_data e right join users u
on e.user_id=u.user_id
where u.user_id is not Null
group by  u.user_id
