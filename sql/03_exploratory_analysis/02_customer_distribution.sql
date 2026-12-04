"customer_id","customer_unique_id","customer_zip_code_prefix","customer_city","customer_state"
SELECT
  customer_state,
  count(*) as  count
from customers
group by customer_state
order by count desc;

SELECT
    customer_city,
    count(*) as count
from customers
group by customer_city
order by count desc;