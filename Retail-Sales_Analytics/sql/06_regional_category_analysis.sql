SELECT 
    region,
    category,
    ROUND(SUM(sales), 2) as revenue,
    ROUND(SUM(profit), 2) as total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0) , 2
    ) as profit_margin_pct,
    ROUND(AVG(discount) * 100, 2) as avg_discount_pct,
    COUNT(distinct order_id) as total_orders
FROM sales_raw
GROUP BY region, category
-- HAVING category = 'Office Supplies';
order by region, total_profit asc;
