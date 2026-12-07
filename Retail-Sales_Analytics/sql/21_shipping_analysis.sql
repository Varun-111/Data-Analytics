-- Which shipping mode is most frequently used, and how much revenue and profit does it generate?

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_units,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 / NULLIF(SUM(sales),0), 2
    ) AS profit_margin_pct
FROM sales_raw
GROUP BY ship_mode
ORDER BY total_orders DESC;


-- How many days does each shipping mode take to deliver orders?
SELECT
    ship_mode,
    COUNT(*) AS total_records,
    ROUND(
        AVG(ship_date - order_date), 2
    ) AS avg_delivery_days,
    MIN(ship_date - order_date) AS min_delivery_days,
    MAX(ship_date - order_date) AS max_delivery_days
FROM sales_raw
GROUP BY ship_mode
ORDER BY avg_delivery_days;


-- Does shipping duration vary across different regions and shipping modes?

SELECT
    region,
    ship_mode,
    COUNT(*) AS total_records,
    ROUND(
        AVG(ship_date - order_date), 2
    ) AS avg_shipping_days,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_raw
GROUP BY region, ship_mode
ORDER BY region, avg_shipping_days;

-- Are orders with longer shipping durations associated with lower profitability?

SELECT
    CASE
        WHEN ship_date - order_date <= 2 THEN '0-2 Days'
        WHEN ship_date - order_date <= 4 THEN '3-4 Days'
        ELSE '5+ Days'
    END AS shipping_duration,
    COUNT(*) AS total_records,
    ROUND(SUM(sales), 2) AS total_revenue,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales), 0), 2
    ) AS profit_margin_pct
FROM sales_raw
GROUP BY shipping_duration
ORDER BY shipping_duration;
