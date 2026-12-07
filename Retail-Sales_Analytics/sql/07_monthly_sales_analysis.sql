SELECT 
    DATE_TRUNC('year', order_date)::DATE AS year,
    ROUND(SUM(Sales), 2) as revenue,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0), 2
    ) as profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_raw
GROUP BY DATE_TRUNC('year', order_date)
order by year;

SELECT 
    DATE_TRUNC('month', order_date)::DATE AS month,
    ROUND(SUM(Sales), 2) as revenue,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0), 2
    ) as profit_margin_pct,
    COUNT(DISTINCT order_id) AS total_orders
FROM sales_raw
GROUP BY DATE_TRUNC('month', order_date)
order by month;
