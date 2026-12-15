with svc_bill as(select
  svc_name,
  bill_date,
  sum(amount) as total_amount
from cloud_costs
where acct_id is not null
group by bill_date, svc_name),

total_bill as(
select
  bill_date,
  sum(amount) as curr_day_total
from cloud_costs
where acct_id is not null
group by bill_date)
,

ranked as (select s.bill_date as billing_day, 
s.svc_name,
s.total_amount,
t.curr_day_total,
row_number() over(partition by s.bill_date order by total_amount desc) as rnk
  from total_bill t join svc_bill s
  on t.bill_date =s.bill_date),
  
 previous_day_data as(select billing_day,
 lag(svc_name) over(order by billing_day) as svc_name,
 lag(total_amount) over(order by billing_day) as total_amount,
 lag(curr_day_total) over(order by billing_day) as prior_day_total 
 from ranked where rnk=1)
 
 select * from previous_day_data where svc_name is not null
