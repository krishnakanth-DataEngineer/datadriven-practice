select
  user_id,
  count(case when month(transaction_date)<=6 then 1 end) as first_half_purchases,
  count(case when month(transaction_date)>6 then 1 end ) as  second_half_purchases,
 CAST(
    COUNT(CASE WHEN MONTH(transaction_date) > 6 THEN 1 END) AS DECIMAL(5,2)
)
/
CAST(
    COUNT(CASE WHEN MONTH(transaction_date) <= 6 THEN 1 END) AS DECIMAL(5,2)
) AS pace_ratio
from transactions t
where year(transaction_date)='2026' and total_amount>0
group by user_id
having CAST(
    COUNT(CASE WHEN MONTH(transaction_date) > 6 THEN 1 END) AS DECIMAL(5,2)
)
/
CAST(
    COUNT(CASE WHEN MONTH(transaction_date) <= 6 THEN 1 END) AS DECIMAL(5,2)
) >= 0.5
