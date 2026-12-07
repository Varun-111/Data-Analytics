-- Analyze revenue and profit by category
SELECT 
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(SALES), 0), 2
    ) as profit_margin_pct,
    COUNT(DISTINCT order_id) as total_orders,
    COUNT(DISTINCT customer_id) as total_customers,
    SUM(quantity) as total_units_sold
FROM sales_raw;


SELECT
    category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin_pct,
    SUM(quantity) AS units_sold
FROM sales_raw
GROUP BY category
ORDER BY revenue DESC;

SELECT 
    ROUND(SUM(sales),2) AS total_revenue,
    COUNT(DISTINCT order_id) as total_orders,
    ROUND(ROUND(SUM(sales),2) / COUNT(DISTINCT order_id) , 2) as average_order_value
FROM sales_raw;
