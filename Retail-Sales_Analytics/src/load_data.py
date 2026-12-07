from pathlib import Path
import os

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL
from sqlalchemy.types import Integer, String, Date, Numeric, Text

BASE_DIR = Path(__file__).resolve().parent.parent

# Loading environment variables.
load_dotenv(BASE_DIR / ".env")

# read the cleaned dataset.
DATA_PATH = BASE_DIR / "data" / "processed" / "cleaned_data.csv"

df = pd.read_csv(
    DATA_PATH,
    parse_dates=["order_date", "ship_date"],
    dtype={"postal_code": "string"}
)

# configure database connection
db_url = URL.create(
    drivername="postgresql+psycopg2",
    username=os.getenv("DB_USER"),
    password=os.getenv("DB_PASSWORD"),
    host=os.getenv("DB_HOST", "localhost"),
    port=int(os.getenv("DB_PORT", "5432")),
    database=os.getenv("DB_name")
)

engine = create_engine(db_url)

# Define postgresSQL column types
column_types = {
    "row_id": Integer(),
    "order_id": String(30),
    "order_date": Date(),
    "ship_date": Date(),
    "ship_mode": String(),
    "customer_id": String(15),
    "customer_name": String(50),
    "segment": String(20),
    "country": String(40),
    "city": String(50),
    "state": String(40),
    "postal_code": String(10),
    "region": String(50),
    "product_id": String(30),
    "category": String(100),
    "product_name": Text(),
    "sales": Numeric(12, 4),
    "quantity": Integer(),
    "discount": Numeric(5,2),
    "profit": Numeric(12, 4)
}

# create table and insert data
with engine.begin() as connection:
    df.to_sql(
        name="sales_raw", #name of the table
        con = connection,
        if_exists = "replace",
        index = False, 
        dtype = column_types,
        chunksize=1000,
        method="multi"
    )

print("Table created and data inserted successfully!")
print("Records loaded:", len(df))

engine.dispose()