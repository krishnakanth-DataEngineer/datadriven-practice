with catogery_avg_price as (
  select
    category,
    avg(price) as  avg_price
    from
      products
    group by category
)

select
  p.product_name,
  p.category,
  p.price,
  c.avg_price
from  products p
 join  catogery_avg_price c
 on p.category=c.category
 where p.price > c.avg_price
