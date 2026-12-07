select
    ROUND(
        sum(sales) / NULLIF(count(distinct customer_id), 0), 2  
    ) as avg_customer_revenue,
    ROUND(
        sum(profit) / NULLIF(count(distinct customer_id), 0), 2
    ) as avg_customer_profit,
    ROUND(
        count(distinct order_id) * 1.0 / NULLIF(count(distinct customer_id), 0), 2
    ) as avg_orders_per_customer
from sales_raw;
