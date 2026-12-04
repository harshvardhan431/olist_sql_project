CREATE TABLE customers (
    customer_id VARCHAR(32) PRIMARY KEY,
    customer_unique_id VARCHAR(32) NOT NULL,
    customer_zip_code_prefix VARCHAR(5),
    customer_city VARCHAR(100),
    customer_state char(2)
);


CREATE TABLE orders (
    order_id varchar(32) PRIMARY key,
    customer_id varchar(32) not null,
     FOREIGN key(customer_id) REFERENCES customers(customer_id),
     order_status varchar(32) not null,
     order_purchase_timestamp timestamp,
     order_approved_at  timestamp,
     order_delivered_carrier_date timestamp,
     order_delivered_customer_date timestamp,
     order_estimated_delivery_date timestamp

);

--"product_id","product_category_name","product_name_lenght","product_description_lenght","product_photos_qty","product_weight_g","product_length_cm","product_height_cm","product_width_cm"
CREATE TABLE products (
    product_id varchar(32) PRIMARY key,
    product_category_name varchar(100),
    product_name_lenght integer,
    product_description_lenght integer,
    product_photos_qty integer,
    product_weight_g integer,
    product_length_cm integer,
    product_height_cm integer,
    product_width_cm integer
);

--"seller_id","seller_zip_code_prefix","seller_city","seller_state"
CREATE TABLE sellers (
    seller_id varchar(32) PRIMARY KEY,
    seller_zip_code_prefix varchar(5),
    seller_city varchar(100) not null,
    seller_state char(2) not null

);
 --order_id","order_item_id","product_id","seller_id","shipping_limit_date","price","freight_value"--
CREATE TABLE order_items (
   order_id varchar(32) not null,
   order_item_id integer not null check(order_item_id > 0),
   product_id varchar(32) not null,
   seller_id varchar(32) not null,
   FOREIGN key (product_id) REFERENCES products(product_id),
   FOREIGN key (seller_id) REFERENCES sellers(seller_id),
   FOREIGN key(order_id) REFERENCES orders(order_id),
   shipping_limit_date timestamp,
   price numeric(10,2),
   freight_value numeric(10,2),
   PRIMARY KEY (order_id,order_item_id)--automatically forces both values to be not null
);

--"review_id","order_id","review_score","review_comment_title","review_comment_message","review_creation_date","review_answer_timestamp"
CREATE TABLE order_reviews (
   review_id varchar(32) not null,
   order_id varchar(32) not null ,
   FOREIGN KEY(order_id) REFERENCES orders(order_id),
   review_score  smallint check(review_score BETWEEN 0 and 6),
   review_comment_title text,
   review_comment_message text,
   review_creation_date timestamp,
   review_answer_timestamp timestamp,
   PRIMARY KEY(review_id,order_id)
);

--"order_id","payment_sequential","payment_type","payment_installments","payment_value"
CREATE TABLE order_payments (
    order_id varchar(32) not null,
 FOREIGN key(order_id) REFERENCES orders(order_id),
  payment_sequential integer not null,
  payment_type varchar(20),
  payment_installments integer,
  payment_value numeric(10,2),
  PRIMARY KEY(order_id,payment_sequential)
);


