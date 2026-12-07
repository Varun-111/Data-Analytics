-- Implementing MoM using LAG()
-- Month-over-Month growth measures how much revenue has increased or decreased compared to the 
-- previous month.

WITH monthly_sales AS (
    SELECT 
        DATE_TRUNC('month', order_date)::DATE as month,
        SUM(sales) as revenue
    FROM sales_raw
    GROUP BY DATE_TRUNC('month', order_date)
),
monthly_revenue_sales AS (
    SELECT 
        month,
        revenue,
        LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    month, 
    ROUND(revenue, 2) as curr_revenue,
    ROUND(previous_month_revenue, 2) as previous_month_revenue,
    ROUND(
        ((revenue - previous_month_revenue) /
        NULLIF(previous_month_revenue, 0)) * 100, 
        2
    ) as mom_growth_pct
FROM monthly_revenue_sales
ORDER BY month;