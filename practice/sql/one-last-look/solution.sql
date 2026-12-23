select
  product_id,
  replace(product_name, 'e', 'E') as modified_name
from products

order by product_id
