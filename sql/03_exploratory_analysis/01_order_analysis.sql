-- order status,monthly order,yearly trends or patterns

--order_id","customer_id","order_status","order_purchase_timestamp","order_approved_at","order_delivered_carrier_date","order_delivered_customer_date","order_estimated_delivery_date"


--order status
SELECT
      order_status
      count(*) as count_of_status
from orders
group by order_status;


--monthly orders

SELECT
     date_trunc('month',order_purchase_timestamp)::date as order_month,
     count(*) as monthly_orders,
from orders
group by date_trunc('month',order_purchase_timestamp)::date
order by order_month asc;

--yearly orders

SELECT 
       date_trunc('year',order_purchase_timestamp)::date as order_year,
       count(*) as yearly_orders
from orders
group by order_year
order by order_year asc;