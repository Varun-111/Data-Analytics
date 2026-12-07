-- select customer_id, customer_name, count(distinct order_id) as total_orders
-- from sales_raw
-- group by customer_id, customer_name
-- order by total_orders desc
-- limit 10;


with customer_orders as (
    select 
        customer_id, customer_name,
        count(distinct order_id) as total_orders,
        sum(profit) as customer_profit,
        sum(sales) as customer_revenue
    from sales_raw
    group by customer_id, customer_name
),
customer_repeat_info as (
    select
        case
            when total_orders BETWEEN 1 AND 3 then 'Low Frequency Customers'
            when total_orders BETWEEN 4 AND 6 then 'Medium Frequency Customers'
            else 'High Frequency Customers'
        end as customer_type,
        count(*) as total_customers,
        sum(customer_profit) as total_customer_profit_by_type,
        sum(customer_revenue) as total_customer_revenue_by_type
    from customer_orders
    group by customer_type
    order by total_customers desc
)
select 
    customer_type,
    total_customers, 
    ROUND(
        total_customers * 100.0 / NULLIF(SUM(total_customers) OVER(), 0), 2
    ) as customer_type_pct,
    total_customer_profit_by_type,
    total_customer_revenue_by_type,
    ROUND(
        total_customer_profit_by_type * 100.0 / NULLIF(SUM(total_customer_profit_by_type) OVER(), 0), 2
    ) as customer_profit_pct,
    ROUND(
        total_customer_revenue_by_type * 100.0 / NULLIF(SUM(total_customer_revenue_by_type) OVER(), 0), 2
    ) as customer_revenue_pct
from customer_repeat_info ;


