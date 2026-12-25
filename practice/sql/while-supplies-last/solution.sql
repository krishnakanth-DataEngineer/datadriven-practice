select
  p.category,
  count(distinct p.product_id) as product_sold,
  sum(t.total_amount) as total_revenue
from transactions t join products p
on t.product_id = p.product_id
where p.in_stock is True
group by p.category
order by total_revenue desc
