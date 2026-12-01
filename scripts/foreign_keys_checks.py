from pathlib import Path
import logging
import pandas as pd

BASE_PATH=Path(__file__).resolve().parent.parent
DATA_DIR=BASE_PATH / "data" / "raw"
logger=logging.getLogger(__name__)

customers=pd.read_csv(DATA_DIR / "olist_customers_dataset.csv")
orders=pd.read_csv(DATA_DIR / "olist_orders_dataset.csv")
items=pd.read_csv(DATA_DIR / "olist_order_items_dataset.csv")
seller=pd.read_csv(DATA_DIR / "olist_sellers_dataset.csv")
product=pd.read_csv(DATA_DIR / "olist_products_dataset.csv")
review=pd.read_csv(DATA_DIR / "olist_order_reviews_dataset.csv")
payment=pd.read_csv(DATA_DIR / "olist_order_payments_dataset.csv")

relationships=[
    (orders,"customer_id",customers,"customer_id"),
    (items,"order_id",orders,"order_id"),
    (items,"seller_id",seller,"seller_id"),
    (review,"order_id",orders,"order_id"),
    (items,"product_id",product,"product_id"),
    (payment,"order_id",orders,"order_id")
]

for child,child_col,parent,parent_col in relationships:
    logger.info("the for realtionship is hit")

    invalid_records=child[~child[child_col].isin(parent[parent_col])]
   
    print(f" checking the relationship for child {child_col} and parent {parent_col}")
    print("invalid foreign key length",len(invalid_records))
    print("distinct invalid ids are",invalid_records[child_col].nunique())

    if len(invalid_records) > 0 :
        print(invalid_records[[child_col]].head(10))
