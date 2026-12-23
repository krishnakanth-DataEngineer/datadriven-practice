select *,
cast(duration_seconds as  decimal(5,1)) as duration_decimal,
(select
  max(duration_seconds)
from content_items) - cast(duration_seconds as decimal(5,1))
 as diff_from_longest
from content_items
