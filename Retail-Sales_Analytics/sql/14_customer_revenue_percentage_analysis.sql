-- with total_info as (
--     select 
--         sum(profit) as total_profit,
--         sum(sales) as total_revenue
--     from sales_raw
-- ),
-- customer_info as (
--     select 
--         customer_id, customer_name,
--         sum(profit) as customer_profit,
--         sum(sales) as customer_revenue
--     from sales_raw
--     group by customer_id, customer_name
-- )
-- select 
--     c.customer_id, 
--     c.customer_name, 
--     t.total_revenue,
--     t.total_profit,
--     c.customer_revenue,
--     c.customer_profit,
--     round(
--         c.customer_revenue * 100.0 / t.total_revenue, 2
--     ) as customer_revenue_pct, 
--     round(
--         c.customer_profit * 100.0 / t.total_profit , 2
--     ) as customer_profit_pct    
-- from customer_info c
-- CROSS JOIN total_info t
-- ORDER BY customer_revenue_pct DESC;


WITH customer_info as (
    select 
        customer_id, customer_name,
        SUM(profit) AS customer_profit,
        SUM(sales) AS customer_revenue
    FROM sales_raw
    GROUP BY customer_id, customer_name
)
SELECT
    customer_id,
    customer_name,
    customer_revenue,
    customer_profit,
    ROUND(
        customer_revenue * 100.0 / NULLIF(SUM(customer_revenue) OVER(), 0), 2
    ) AS customer_revenue_pct,
    ROUND(customer_profit * 100.0 / NULLIF(SUM(customer_profit) OVER(), 0) , 2) as customer_profit_pct
from customer_info
order by customer_profit_pct desc
LIMIT 15;