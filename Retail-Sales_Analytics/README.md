# Retail Sales & Profitability Analytics

## Project overview

An end-to-end analytics portfolio project using the **Sample Superstore** sales dataset. The goal is to investigate sales performance, profitability, discounts, products, and regional trends, then communicate actionable business insights.

**Current status:** Data exploration and initial cleaning/validation completed. PostgreSQL integration, SQL analysis, and Power BI reporting are planned.

## Business questions

- Which products and categories generate the most sales and profit?
- Which regions or segments are underperforming?
- How do sales and profit change over time?
- How are discounts associated with profit margins and losses?
- Which transactions merit further investigation?

## Technology stack

| Tool | Purpose | Status |
| --- | --- | --- |
| Python, Pandas | Data exploration, cleaning, validation | Completed (initial pass) |
| VS Code, virtual environment | Development environment | Set up |
| PostgreSQL, SQLAlchemy | Data storage and SQL analysis | Planned |
| Power BI Desktop | Interactive reporting | Planned; not installed yet |
| Git / GitHub | Version control and portfolio presentation | Planned |

No separate Jupyter or Anaconda installation is required for the current workflow.

## Dataset

- **Source:** [Sample Superstore dataset on Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
- **Raw file:** `data/raw/Sample - Superstore.csv` (adjust if your local filename differs)
- **Processed file:** `data/processed/cleaned_data.csv`
- **Records:** 9,994
- **Columns:** 21
- **Categories:** Furniture, Office Supplies, Technology
- **Example fields:** Order ID, Order Date, Ship Date, Customer ID, Category, Sales, Quantity, Discount, Profit

The dataset contains **order line items**: multiple rows can share the same `Order ID` because an order may contain multiple products. A repeated order ID alone is not a duplicate record.

## Project structure

```text
Retail-Sales_Analytics/
├── data/
│   ├── raw/
│   │   └── Sample - Superstore.csv
│   └── processed/
│       └── cleaned_data.csv
├── src/
│   ├── explore_data.py
│   └── clean_data.py
├── sql/
├── dashboards/
├── reports/
├── requirements.txt
└── README.md
```

A local `.venv/` folder may also be present; do not commit it to Git.

## Progress log

### Phase 1 — Environment setup — Completed

- Created the project directory structure.
- Set up a Python virtual environment.
- Installed initial Python dependencies and generated `requirements.txt`.
- Confirmed PostgreSQL is installed locally; project database setup is still pending.

### Phase 2 — Initial data exploration — Completed

Implemented in `src/explore_data.py` using Pandas:

- Inspected the first five records with `df.head()`.
- Examined dataset dimensions, column names, and types.
- Checked missing values and exact duplicate rows.
- Reviewed numerical summaries and product categories.

**Observed results:**

| Check | Result |
| --- | ---: |
| Rows | 9,994 |
| Columns | 21 |
| Missing values across reported columns | 0 |
| Exact duplicate rows | 0 |
| Minimum sales | 0.444 |
| Maximum sales | 22,638.480 |
| Minimum profit | -6,599.978 |
| Maximum profit | 8,399.976 |
| Minimum discount | 0 |
| Maximum discount | 0.80 |

**Interpretation:** The initial checks found no missing values or fully duplicated rows. Large negative and positive profit values warrant business analysis; they are not automatically data errors.

### Phase 3 — Initial data cleaning and validation — Completed

Implemented in `src/clean_data.py`:

1. **Column naming:** Standardized headers to lowercase `snake_case`, for example `Order Date` → `order_date` and `Sub-Category` → `sub_category`.
2. **Date parsing:** Converted `order_date` and `ship_date` using the source format `%m/%d/%Y`.
3. **Postal codes:** Converted postal codes to strings and padded them to five characters with `.str.zfill(5)` to preserve leading zeros. Postal codes are identifiers, not quantities.
4. **Business-rule validation:** Checked for nonpositive sales, nonpositive quantities, discounts outside 0–1, and shipping dates earlier than order dates.
5. **Export:** Saved the prepared dataset as `data/processed/cleaned_data.csv`.

**Actual validation output:**

```text
Invalid sales: 0
Invalid quantities: 0
Invalid discounts: 0
Ship dates before order dates: 0

Cleaned dataset saved successfully!
Shape: (9994, 21)
Output: data/processed/cleaned_data.csv
```

**Data-quality conclusion:** All **implemented checks** passed, and no records needed to be removed based on those checks. This does **not** prove that every value is correct or that the data has passed all possible quality tests.

**CSV caveat:** CSV files do not retain Pandas data types as schema metadata. We will explicitly specify types when loading into PostgreSQL, especially for dates and postal codes.

## Initial business observation — Loss-making transaction

One inspected order line has the following values:

| Metric | Value |
| --- | ---: |
| Sales | $957.5775 |
| Quantity | 5 |
| Discount | 45% |
| Profit | -$383.0310 |

Derived calculations (assuming `Sales` is revenue after discount and `Profit` equals revenue minus relevant costs):

- **Average revenue per unit:** $957.5775 / 5 ≈ **$191.52**.
- **Estimated price before discount:** $957.5775 / (1 - 0.45) ≈ **$1,741.05** for the line.
- **Implied cost:** $957.5775 - (-$383.0310) ≈ **$1,340.61**.
- **Profit margin:** (-$383.0310 / $957.5775) × 100 = **-40%**.

**Business interpretation:** The transaction generated approximately $957.58 in sales but lost $383.03. A 45% discount is present, but one record is insufficient to establish that the discount caused the loss. Later SQL analysis will examine discount levels against profit margins across categories, products, and regions.

## Next steps

- [x] Create Python project and dependencies.
- [x] Explore the raw dataset.
- [x] Standardize columns, parse dates, and normalize postal codes.
- [x] Run initial business-rule validations and export the prepared CSV.
- [ ] Create PostgreSQL database `retail_sales_db`.
- [ ] Design SQL table(s) with appropriate data types and constraints.
- [ ] Load 9,994 processed rows into PostgreSQL with Python / SQLAlchemy.
- [ ] Verify loaded row counts, nulls, and sample records.
- [ ] Analyze monthly sales, profit margins, regional performance, products, and discount effects with SQL.
- [ ] Install Power BI Desktop and build an interactive dashboard.
- [ ] Write final business recommendations and add dashboard screenshots.
- [ ] Publish a polished portfolio repository on GitHub.

## How to run the completed steps

From the project root in a terminal with the virtual environment activated:

```powershell
pip install -r requirements.txt
python src/explore_data.py
python src/clean_data.py
```

Ensure the raw CSV is present at the path expected by the scripts. The cleaning script writes `data/processed/cleaned_data.csv`.

## Notes for future improvements

- Investigate extreme profits and losses without automatically discarding them.
- Check uniqueness of `row_id`, consistency of product/customer attributes, and other business rules.
- Record the dataset's time coverage and confirm date parsing with sample records.
- Keep credentials out of the repository; use environment variables and a `.gitignore` file.
- Keep analytical conclusions separate from assumptions or hypotheses.

---

*This README is a living project log. Update it after each implementation phase with actual results, decisions, and next actions.*
