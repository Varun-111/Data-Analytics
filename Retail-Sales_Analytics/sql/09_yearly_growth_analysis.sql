with yearly_sales AS (
    SELECT 
        DATE_TRUNC('year', order_date)::DATE as year,
        SUM(sales) as revenue
    FROM sales_raw
    GROUP by DATE_TRUNC('year', order_date)
),
yearly_sales_analysis AS (
    SELECT year,
        revenue,
        LAG(revenue) OVER (ORDER BY year) as prev_year_revenue
    FROM yearly_sales
)

SELECT 
    year,
    ROUND(revenue, 2) as curr_year_revenue,
    ROUND(prev_year_revenue, 2) as prev_year_revenue,
    ROUND(
        ((revenue - prev_year_revenue) / 
        NULLIF(prev_year_revenue, 0)) * 100 , 2
    ) as yoy_growth_pct
FROM yearly_sales_analysis
order by year;
