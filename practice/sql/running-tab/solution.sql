select user_id,
  transaction_date,
  total_amount,
sum(total_amount) over (partition by user_id 
     order by transaction_date) as cumulative_spend
from transactions
