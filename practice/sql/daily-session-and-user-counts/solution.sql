select
  cast(session_start as  DATE) as session_date,
  count(*) as total_sessions,
  count(distinct user_id) as unique_users
from user_sessions
group by  cast(session_start as  DATE)
