WITH monthly_yoy_sales AS (
    SELECT 
        DATE_TRUNC('month', order_date)::DATE AS month,
        SUM(sales) AS revenue
    FROM sales_raw
    GROUP BY DATE_TRUNC('month', order_date)
),
monthly_yoy_sales_analysis AS (
    SELECT
        month,
        revenue,
        LAG(revenue, 12) OVER (ORDER BY month) AS prev_year_revenue
    FROM monthly_yoy_sales
)

SELECT 
    month,
    ROUND(revenue, 2) AS curr_month_revenue,
    ROUND(prev_year_revenue, 2) AS prev_year_revenue,
    ROUND(
        ((revenue - prev_year_revenue) /
        NULLIF(prev_year_revenue, 0)) * 100,
        2
    ) AS monthly_yoy_growth_pct
FROM monthly_yoy_sales_analysis
ORDER BY month;
