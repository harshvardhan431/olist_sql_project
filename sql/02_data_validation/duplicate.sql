select 
     customer_id,
     count(*) as no_of_times_repeated
from customers
group by customer_id
having count(*) >1;


SELECT 
    order_id,
    order_item_id,
    count(*) as no_of_times_repeated
from order_items
group by order_id,order_item_Id
HAVING count(*) >1;