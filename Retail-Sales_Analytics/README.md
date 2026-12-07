# Retail Sales & Profitability Analytics

## Project Overview

This project focuses on analyzing retail sales data to uncover business insights related to sales performance, profitability, customer behavior, regional performance, discount strategies, and shipping operations.

The goal is to transform raw retail transaction data into meaningful business insights using **Python, PostgreSQL, and SQL**.

The analysis helps identify profitable product categories, loss-making segments, customer purchasing patterns, and areas where business performance can be improved.

## Business Objectives

- Analyze overall sales and profitability.
- Identify top-performing and underperforming product categories.
- Understand the relationship between discounts and profitability.
- Compare sales and profit performance across regions.
- Analyze monthly and yearly sales trends and growth.
- Identify high-value, repeat, and loss-making customers.
- Perform customer segmentation using RFM analysis.
- Evaluate shipping performance and its relationship with profitability.

## Tech Stack

| Technology | Purpose |
|---|---|
| Python | Data exploration and cleaning |
| Pandas & NumPy | Data manipulation and preprocessing |
| PostgreSQL | Data storage and querying |
| SQL | Business analysis and insight generation |
| SQLAlchemy | Python–PostgreSQL integration |
| Matplotlib | Data exploration and visualization |
| Git & GitHub | Version control |

## Dataset

**Dataset:** Sample Superstore

The dataset contains retail transaction records with information about orders, customers, products, sales, discounts, profits, and shipping.

- Total records: 9,994
- Total columns: 21
- Data period: 2014–2017
- Missing values: 0
- Duplicate records: 0

### Key Dataset Columns

| Column | Description |
|---|---|
| Order ID | Unique order identifier |
| Order Date | Date the order was placed |
| Ship Date | Date the order was shipped |
| Ship Mode | Shipping method |
| Customer ID | Unique customer identifier |
| Customer Name | Customer name |
| Segment | Customer segment |
| Region | Sales region |
| Category | Product category |
| Sub-Category | Product subcategory |
| Sales | Revenue generated |
| Quantity | Units sold |
| Discount | Discount applied |
| Profit | Profit or loss generated |

## Project Workflow

### 1. Data Exploration

Used Python and Pandas to explore the dataset and understand its structure.

Activities:
- Inspected dataset dimensions and data types.
- Analyzed missing values and duplicate records.
- Examined statistical summaries.
- Identified columns requiring data type corrections.

### 2. Data Cleaning and Preprocessing

Performed data cleaning using Python.

Activities:
- Standardized column names.
- Converted order and shipping dates into appropriate date formats.
- Converted postal codes into string format.
- Validated sales, quantity, discount, and shipping date values.
- Checked data consistency and integrity.

The cleaned dataset was exported as a CSV file for database loading.

### 3. Database Loading

- Created a PostgreSQL database named `retail_sales_db`.
- Used SQLAlchemy and Pandas to load the cleaned dataset.
- Defined appropriate column data types during loading.
- Loaded all 9,994 records into the `sales_raw` table.

### 4. SQL Business Analysis

Performed business analysis using PostgreSQL queries, including aggregations, joins, Common Table Expressions (CTEs), window functions, and date-based analysis.

## Analysis Performed

### 1. Business Overview
- Total revenue and profit.
- Overall profit margin.
- Total orders and customers.
- Total units sold.
- Average order value.

### 2. Category and Discount Analysis
- Sales and profitability by category and subcategory.
- Identification of loss-making product categories.
- Discount impact analysis.
- Identification of high-discount transactions associated with losses.

### 3. Regional Analysis
- Revenue and profit across regions.
- Regional profit margin comparison.
- Category-level performance within each region.
- Identification of underperforming regions.

### 4. Time-Based Analysis
- Monthly and yearly sales trends.
- Month-over-month (MoM) growth.
- Year-over-year (YoY) growth.
- Monthly and annual profitability trends.

### 5. Customer Analysis
- Top customers by revenue and profit.
- Identification of loss-making customers.
- Customer profitability segmentation.
- Repeat versus one-time customer analysis.
- Customer purchase frequency segmentation.
- Customer revenue and profit contribution.
- Basic historical Customer Lifetime Value (CLV).
- Customer acquisition and retention analysis.
- Cohort retention analysis.
- RFM (Recency, Frequency, Monetary) customer segmentation.

### 6. Shipping Analysis
- Shipping mode performance.
- Average order-to-shipment duration.
- Shipping performance across regions.
- Relationship between shipping duration and profitability.

## Key Business Insights

The following findings were identified from the analysis:

### Overall Business Performance

- Total revenue: **$2,297,200.86**
- Total profit: **$286,397.02**
- Overall profit margin: **12.47%**
- Total orders: **5,009**
- Total customers: **793**

### Category Performance

- Technology generated the highest revenue and profit.
- Office Supplies contributed the highest sales volume in units.
- Furniture had a significantly lower profit margin compared with the other categories.
- Tables and Bookcases were the major loss-making Furniture subcategories.

### Discount Analysis

- Furniture transactions with discounts of 30% or higher showed negative aggregate profit margins.
- Higher discount levels were associated with weaker profitability.
- Tables contributed the largest share of losses among high-discount Furniture transactions.

### Regional Performance

- West generated the highest revenue and profit.
- Central had the lowest profit and profit margin.
- Central's Furniture category was loss-making, contributing to its weaker regional performance.

### Sales Trends

- Revenue increased by approximately **51.41%** between 2014 and 2017.
- Profit increased by approximately **88.60%** during the same period.
- 2017 recorded the highest annual revenue and profit.

### Customer Analysis

- 638 customers (80.45%) were profitable.
- 155 customers (19.55%) generated an overall loss.
- 781 customers (98.49%) were repeat customers.
- RFM analysis identified customer groups such as Champions, Loyal Customers, Potential Loyalists, At Risk, and Hibernating customers.

### Shipping Analysis

- Orders shipped within 0–2 days had the highest profit margin at **13.55%**.
- Orders in the 5+ day group generated the highest total revenue and profit.
- Shipping duration and profitability did not show a perfectly linear relationship.

*Note: Shipping duration is calculated using Ship Date minus Order Date. It represents order-to-shipment time, not actual customer delivery time. Discount and shipping findings indicate associations and should not be interpreted as proof of causation.*

## Project Structure

```text
Retail-Sales_Analytics/
│
├── data/
│   ├── raw/
│   │   └── Sample - Superstore.csv
│   │
│   └── processed/
│       └── cleaned_data.csv
│
├── src/
│   ├── explore_data.py
│   ├── clean_data.py
│   └── load_data.py
│
├── sql/
│   ├── 01_business_overview.sql
│   ├── 02_category_deep_dive.sql
│   ├── 03_discount_analysis.sql
│   ├── ...
│   └── shipping analysis queries
│
├── .gitignore
├── requirements.txt
└── README.md
```

## How to Run the Project

### Prerequisites

- Python 3.x
- PostgreSQL
- Git

### 1. Clone the Repository

```bash
git clone url
cd Retail-Sales_Analytics
```

### 2. Create a Virtual Environment

```bash
python -m venv venv
```

Activate it:

**Windows:**
```bash
venv\Scripts\activate
```

**Linux / macOS:**
```bash
source venv/bin/activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure PostgreSQL

Create a PostgreSQL database:

```sql
CREATE DATABASE retail_sales_db;
```

Configure your database credentials in the `.env` file according to the environment variable names used in `src/load_data.py`.

Do not commit your `.env` file or database credentials to GitHub.

### 5. Run Python Scripts

Execute the scripts in the following order:

```bash
python src/explore_data.py
python src/clean_data.py
python src/load_data.py
```

### 6. Execute SQL Analysis

Connect to the `retail_sales_db` database and execute the SQL scripts available in the `sql/` directory.

## Future Improvements

- Develop an interactive Power BI dashboard.
- Create an executive-level sales and profitability dashboard.
- Build customer and RFM segmentation visualizations.
- Add automated data validation and reporting.
- Explore advanced analytics for sales forecasting and customer behavior.

## Conclusion

This project demonstrates an end-to-end retail analytics workflow, starting from raw data exploration and cleaning to PostgreSQL database loading and SQL-based business analysis.

It highlights practical skills in Python, SQL, data preprocessing, database integration, analytical problem-solving, and translating business data into actionable insights.

---

**Author:** Varun

**Project:** Retail Sales & Profitability Analytics