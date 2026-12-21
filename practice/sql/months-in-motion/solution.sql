select
  month(transaction_date) as month,
  count(distinct user_id) as unique_users,
  count(*) as total_transactions

from transactions
where total_amount >= 50
group by month(transaction_date)
