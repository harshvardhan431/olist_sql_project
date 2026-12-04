"order_id","payment_sequential","payment_type","payment_installments","payment_value"
SELECT
       payment_type,
       count(*) as count,
       sum(payment_value) as total_sum,
       round(avg(payment_value),2) as average,
from order_payments
group by payment_type
order by total_sum desc;

SELECT
     payment_installments,
     count(*) as count,
     sum(payment_value) as total_sum,
     round(avg(payment_value),2) as average
from order_payments
group by payment_installments
order by count desc;


SELECT 
     count(*) as count,
     sum(payment_value) as total_sum,
     avg(payment_value) as average,
     min(payment_value) as minimum,
     max(payment_value) as max_value,
     round(stddev(payment_value),2) as payment_std_dev
from order_payments;

select
   order_id,
   payment_value
from orders
order by payment_value DESC
limit 1;

union ALL

SELECT
      order_id,
      payment
from order_payments
order by payment_value ASC
limit 1;

