from pathlib import Path
import pandas as pd
BASE_DIR = Path(__file__).resolve().parent.parent

RAW_PATH = BASE_DIR / "data" / "raw" / "Sample-Superstore.csv"
OUTPUT_PATH = BASE_DIR / "data" / "processed" / "cleaned_data.csv"

# Read raw data
df = pd.read_csv(RAW_PATH, encoding="latin1")

# Standardize column names
df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace("-", "_", regex=False)
    .str.replace(" ", "_", regex=False)
)

# Convert dates (dataset uses month/day/year)
df['order_date'] = pd.to_datetime(
    df['order_date'], format = "%m/%d/%Y"
)  #this converts the values into actual datetime objects.

df["ship_date"] = pd.to_datetime(
    df["ship_date"], format="%m/%d/%Y"
)

# Convert postal codes to strings
df["postal_code"] = df["postal_code"].astype("string").str.zfill(5)

# Validate business rules.
print("Invalid sales:", (df["sales"]<=0).sum())
print("Invalid quantities:", (df["quantity"] <= 0).sum())

print(
    "Invalid discounts:",
    ((df["discount"] < 0) | (df["discount"] > 1)).sum()
)

print(
    "Ship dates before order dates:",
    (df["ship_date"] < df["order_date"]).sum()
)

# Step-6: Save cleaned data
OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(OUTPUT_PATH, index=False)

print("\nCleaned dataset saved successfully!")
print("Shape: ",df.shape)
print("Output: ", OUTPUT_PATH)