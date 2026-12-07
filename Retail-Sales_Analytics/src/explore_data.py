from pathlib import Path
import pandas as pd

# Get the project root directory
BASE_DIR = Path(__file__).resolve().parent.parent

# location of our raw dataset
DATA_PATH = BASE_DIR / "data" / "raw" / "Sample-Superstore.csv"

# Read csv into python dataframe
df = pd.read_csv(DATA_PATH, encoding="latin1")

# Display basic information
print("First 5 rows: ")
print(df.head())

# print("\nDataset Shape:")
# print(df.shape)

# print("\nColumn names:")
# print(df.columns.tolist())

# print("\nData types and non-null counts:")
# df.info()

# Check missing values
print("\nMissing values per column:")
print(df.isnull().sum())

# Check duplicate rows
print("\nDuplicate rows:")
print(df.duplicated().sum())

# Summary statistics for numerical columns
print("\nNumerical Summary:")
print(df.describe())

# Check unique categories in the Category column
print("\nProduct categories:")
print(df["Category"].unique())

