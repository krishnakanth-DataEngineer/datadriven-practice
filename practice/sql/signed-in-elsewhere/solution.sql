select
  u.username,
  d.device_type
from user_sessions us
join users u
on u.user_id=us.user_id
join devices d
on d.device_id=us.device_id
group by u.username , d.device_type
