Select
    region,
    ROUND(SUM(sales), 2) as revenue,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND(
        SUM(profit) * 100 / NULLIF(SUM(sales), 0) , 2
    ) as profit_margin_pct,
    COUNT(DISTINCT order_id) as total_orders,
    SUM(quantity) as units_sold
From sales_raw
GROUP BY region
ORDER BY revenue DESC;