-- SELECT 
--     customer_id, 
--     customer_name,
--     ROUND(SUM(profit), 2) AS total_profit,
--     CASE
--         WHEN SUM(profit) < 0 THEN 'Loss-Making'
--         WHEN SUM(profit) > 0 THEN 'Profit-Making'
--         ELSE 'Break-Even'
--     END AS profit_status
-- FROM sales_raw
-- GROUP BY customer_id, customer_name
-- ORDER BY total_profit DESC;

SELECT
    profit_status,
    COUNT(*) as total_customers
FROM (
    SELECT 
        customer_id,
        CASE 
            WHEN SUM(profit) < 0 THEN 'LOSS-MAKING'
            WHEN SUM(profit) > 0 THEN 'PROFIT-MAKING'
            ELSE 'BREAK-EVEN'
        END AS profit_status
    FROM sales_raw
    GROUP BY customer_id
) as customer_segments
GROUP BY profit_status
order by total_customers desc;