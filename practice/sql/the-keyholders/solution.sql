select
  count(distinct owner_id)
from api_tokens
where year(issued)='2026'
