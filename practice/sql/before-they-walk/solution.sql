with top_users as(
select user_id, sum(total_amount) as lifetime_spend
from transactions 
group by user_id
order by lifetime_spend desc
limit 10)

select
  t.user_id,
  u.username,
  t.lifetime_spend
from top_users t
join users u
on t.user_id=u.user_id
