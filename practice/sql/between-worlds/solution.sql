with valid_users as (select
u.user_id
from   devices d
left join
  user_sessions u
on u.device_id=d.device_id
where u.user_id is not NULL
group by u.user_id
having count(distinct d.device_type)>1)

select
  v.user_id,
  d.os_name,
  d.device_type,
  u.session_start
from valid_users v left join user_sessions u
on v.user_id =u.user_id
join devices d
on d.device_id = u.device_id
where os_name is not null and device_type is not null
