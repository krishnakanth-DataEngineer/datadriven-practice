with window_stream as (select
  topic,
  offset,
  lag(offset) over(partition by topic order by offset) prev_offset,
  dense_rank() over(partition by topic order by offset) msg_rank,
  row_number() over(partition by topic order by offset) msg_row_num
from stream_msgs)

select *,
cast( msg_rank as decimal(5,3))/cast(msg_row_num as decimal(5,3))as new_offset_share 
from window_stream 
where prev_offset is not NULL
