-- Analyze profitability by sub category

SELECT
    category, 
    sub_category,
    ROUND(SUM(sales), 2) AS revenue,
    ROUND(SUM(profit), 2) AS profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin_pct,
    ROUND(AVG(discount), 2) AS avg_discount,
    SUM(quantity) AS units_sold
FROM sales_raw
GROUP BY category, sub_category
ORDER BY category, profit ASC;