select
  user_id,
  count(*) as session_count
from user_sessions
group by  user_id
having count(*)>3
