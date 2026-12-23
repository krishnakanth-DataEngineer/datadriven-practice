select 
  count(distinct t.user_id)
from transactions t
join users u
on t.user_id=u.user_id
where date_format(t.transaction_date,'%y-%m' )='26-04' and u.account_status='active'
