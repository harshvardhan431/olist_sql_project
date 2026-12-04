select 'customers' as table_name,count(*) as total_rows from customers
union ALL
select 'orders' as table_name,count(*) as total_rows from orders
union ALL
select 'seller' as table_name,count(*) as total_rows from sellers
union ALL
select 'reviews' as table_name,count(*) as total_rows from order_reviews
union ALL
select 'products' as table_name,count(*) as total_rows from products
union ALL
select 'payments' as table_name,count(*) as total_rows from order_payments
union ALL
select 'order_items' as table_name,count(*) as total_rows from order_items;