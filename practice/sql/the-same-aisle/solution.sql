select
  user_id,
  count(*) as purchase_count

from transactions t
join products p
on t.product_id=p.product_id
where p.category='Electronics'
group by t.user_id
order by purchase_count desc
