with previous_time as (select
user_id,
endpoint,
call_time,
lag(call_time) over(partition by user_id, endpoint order by call_time) as previous_call,
err_msg
from api_calls),

error_calls as(
select *
  from previous_time
  where err_msg is not null and datediff(minute, previous_call, call_time)<=5
)

select 
  user_id, endpoint, count(*) as retry_count
   from error_calls
group by user_id, endpoint
