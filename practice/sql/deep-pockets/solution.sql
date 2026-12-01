select
  user_id,
  sum(total_amount) as total_revenue
from transactions 
where year(transaction_date)='2026' and month(transaction_date)='03'
group by user_id
