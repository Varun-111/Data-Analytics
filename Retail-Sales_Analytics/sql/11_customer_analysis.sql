select 
    customer_name, 
    customer_id, 
    sum(sales) as revenue, 
    sum(profit) as total_profit, 
    round(
        sum(profit) * 100.0 / NULLIF(sum(sales), 0), 2
    ) as profit_margin_pct,
    count(DISTINCT order_id) as total_orders
from sales_raw
group by customer_name, customer_id
having sum(profit) < 0
order by revenue desc
limit 10;


-- GT-14635 Customer ID has the least profit margin percentage. 
SELECT
    order_id,
    order_date,
    product_name,
    category,
    sub_category,
    sales,
    quantity,
    discount,
    profit
FROM sales_raw
WHERE customer_id = 'GT-14635'
ORDER BY profit ASC;