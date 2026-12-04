SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS customer_id_null,
    COUNT(*) FILTER (WHERE customer_unique_id IS NULL) AS customer_unique_id_null,
    COUNT(*) FILTER (WHERE customer_zip_code_prefix IS NULL) AS zip_code_null,
    COUNT(*) FILTER (WHERE customer_city IS NULL) AS city_null,
    COUNT(*) FILTER (WHERE customer_state IS NULL) AS state_null
FROM customers;

--"order_id","order_item_id","product_id","seller_id","shipping_limit_date","price","freight_value"
SELECT
 count(*) filter(where order_id is null) as order_id_null,
 count(*) filter(where  order_item_id is null) as order_item_id_null,
 count(*) filter(where product_id is null) as product_id_null,
 count(*) filter(where seller_id is null) as seller_id_null,
 count(*) filter(where shipping_limit_date is null) as shipping_null,
 count(*) filter(where price is null) as price_null,
 count(*) filter(where freight_value is null) as freight_null
 from order_items;

 SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_null,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS customer_id_null,
    COUNT(*) FILTER (WHERE order_status IS NULL) AS status_null,
    COUNT(*) FILTER (WHERE order_purchase_timestamp IS NULL) AS purchase_date_null,
    COUNT(*) FILTER (WHERE order_approved_at IS NULL) AS approved_date_null,
    COUNT(*) FILTER (WHERE order_delivered_carrier_date IS NULL) AS carrier_date_null,
    COUNT(*) FILTER (WHERE order_delivered_customer_date IS NULL) AS delivered_date_null,
    COUNT(*) FILTER (WHERE order_estimated_delivery_date IS NULL) AS estimated_date_null
FROM orders;
-- product tables consist of null values  category name,name_length,description_length,weight only 2 
SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS product_id_null,
    COUNT(*) FILTER (WHERE product_category_name IS NULL) AS category_null,
    COUNT(*) FILTER (WHERE product_name_lenght IS NULL) AS name_length_null,
    COUNT(*) FILTER (WHERE product_description_lenght IS NULL) AS description_length_null,
    COUNT(*) FILTER (WHERE product_photos_qty IS NULL) AS photos_null,
    COUNT(*) FILTER (WHERE product_weight_g IS NULL) AS weight_null,
    COUNT(*) FILTER (WHERE product_length_cm IS NULL) AS length_null,
    COUNT(*) FILTER (WHERE product_height_cm IS NULL) AS height_null,
    COUNT(*) FILTER (WHERE product_width_cm IS NULL) AS width_null
FROM products;

SELECT
    COUNT(*) FILTER (WHERE seller_id IS NULL) AS seller_id_null,
    COUNT(*) FILTER (WHERE seller_zip_code_prefix IS NULL) AS zip_code_null,
    COUNT(*) FILTER (WHERE seller_city IS NULL) AS city_null,
    COUNT(*) FILTER (WHERE seller_state IS NULL) AS state_null
FROM sellers;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_null,
    COUNT(*) FILTER (WHERE payment_sequential IS NULL) AS sequential_null,
    COUNT(*) FILTER (WHERE payment_type IS NULL) AS payment_type_null,
    COUNT(*) FILTER (WHERE payment_installments IS NULL) AS installments_null,
    COUNT(*) FILTER (WHERE payment_value IS NULL) AS payment_value_null
FROM order_payments;

SELECT
    COUNT(*) FILTER (WHERE review_id IS NULL) AS review_id_null,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS order_id_null,
    COUNT(*) FILTER (WHERE review_score IS NULL) AS score_null,
    COUNT(*) FILTER (WHERE review_comment_title IS NULL) AS title_null,
    COUNT(*) FILTER (WHERE review_comment_message IS NULL) AS message_null,
    COUNT(*) FILTER (WHERE review_creation_date IS NULL) AS creation_date_null,
    COUNT(*) FILTER (WHERE review_answer_timestamp IS NULL) AS answer_date_null
FROM order_reviews;
--title and message are null in huge nubmber