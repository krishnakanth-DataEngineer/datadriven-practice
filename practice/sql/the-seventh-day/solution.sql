with visited_customers as(select
  distinct
  DATE_FORMAT(u.signup_date, '%Y-%m') AS cohort_month,
  u.user_id
from users u
join page_views p
on u.user_id = p.user_id and  
   date_diff('day', u.signup_date, p.viewed_at)>=7
where u.account_status != 'pending_verification'),

registered_customers as(select
  distinct
  DATE_FORMAT(u.signup_date, '%Y-%m') AS cohort_month,
  u.user_id
from users u
left join page_views p
on u.user_id = p.user_id 
where u.account_status != 'pending_verification'),

visted_grouped as(
select cohort_month, count(*) as reatined_users from visited_customers 
group by cohort_month),

registered_grouped as(
select cohort_month, count(*) as total_signups from registered_customers 
group by cohort_month)

select
  r.cohort_month,
  r.total_signups,
  coalesce(v.reatined_users,0) as reatined_users,
  cast((
   cast(coalesce(v.reatined_users,0)as double)
    /r.total_signups)*100 AS DECIMAL(10,1)) as retention_pct
 from
visted_grouped v right join registered_grouped r
 on v.cohort_month=r.cohort_month
 order by r.cohort_month
