select
  msg_id,
  size(split(content," "))  as word_count
from chat_msgs
