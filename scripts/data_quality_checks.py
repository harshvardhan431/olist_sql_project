import pandas as pd
from pathlib import Path
import logging

logger=logging.getLogger(__name__)
BASE_DIR=Path(__file__).resolve().parent.parent
DATA_DIR=BASE_DIR / "data" / "raw"

key_checks={
    "olist_customers_dataset.csv":["customer_id"],
    "olist_order_items_dataset.csv":["order_id","order_item_id"],
    "olist_order_payments_dataset.csv":["order_id","payment_sequential"],
    "olist_products_dataset.csv":["product_id"],
    "olist_orders_dataset.csv":["order_id"],
    "product_category_name_translation.csv":["product_category_name"],
    "olist_sellers_dataset.csv":["seller_id"],
    "olist_order_reviews_dataset.csv":["review_id"]
}

for filename,keys in key_checks.items():
    df=pd.read_csv(DATA_DIR / filename)

    duplicated_count=df.duplicated(subset=keys).sum()
    print(f"the file {filename} contains {duplicated_count} duplicated rows")
    null_count=df[keys].isnull().any(axis=1).sum()
    print("filename",filename)
    print("candidate keys",keys)
    print("duplciated values count is ",duplicated_count)
    print("null values count is ",null_count)


#olist order items dataset
order_items=pd.read_csv(DATA_DIR / "olist_order_items_dataset.csv")
null_orders=order_items.isnull().sum()
print("null order items",null_orders)
duplicate_values=order_items.duplicated().sum()
print("duplicated values are ",duplicate_values)
duplicate_keys=order_items.duplicated(subset=["order_id","order_item_id"]).sum()
print("the duplicate primary keys are",duplicate_keys)

#olist order reveiw checks
reviews=pd.read_csv(DATA_DIR / "olist_order_reviews_dataset.csv")
reviews_null=reviews.isnull().sum()
reviews_duplicate=reviews[reviews.duplicated(subset=["review_id"],keep=False)]
print("the  null values in reveiw file are",reviews_null)

reviews_duplicate_unique=reviews_duplicate["review_id"].nunique()
extra_duplicate=reviews.duplicated(subset=["review_id"]).sum()
print("total_review null values are",reviews_null)
print("the unique duplicate reveiwe are ",reviews_duplicate_unique)
print("extra duplicated id",extra_duplicate)

missing_title=reviews.duplicated(subset="review_comment_title").sum()
print("the missing comment title are ",missing_title)

missing_messages=reviews.duplicated(subset="review_comment_message").sum()
print("the missing message are ",missing_messages)

review_analysis = reviews_duplicate.groupby("review_id").agg(
    occurrences=("review_id", "size"),
    different_orders=("order_id", "nunique"),
    different_scores=("review_score", "nunique")
)

print(review_analysis.describe())
print(review_analysis.head(20))
print(
    reviews_duplicate.groupby("review_id").agg(
        unique_titles=("review_comment_title", "nunique"),
        unique_messages=("review_comment_message", "nunique"),
        unique_creation_dates=("review_creation_date", "nunique"),
        unique_answer_dates=("review_answer_timestamp", "nunique")
    ).describe()
)
duplicate_composte_key=reviews.duplicated(["order_id","review_id"]).sum()
print("the repeation of order_id and review id are",duplicate_composte_key)
