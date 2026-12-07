WITH first_purchase as (
    SELECT
        customer_id,
        MIN(order_date) as first_order_date
    FROM sales_raw
    GROUP BY customer_id
),

customer_year_activity as (
    SELECT DISTINCT
        customer_id,
        EXTRACT(YEAR FROM order_date)::INT as order_year    
    FROM sales_raw
),

customer_classification AS (
    SELECT
        cya.order_year,
        cya.customer_id,
        CASE
            WHEN EXTRACT(YEAR From fp.first_order_date) = cya.order_year
                THEN 'New Customer'
            ELSE 'Returning Customer'
        END as customer_type
    FROM customer_year_activity cya
    JOIN first_purchase fp
    ON cya.customer_id = fp.customer_id
)

select 
    order_year,
    count(*) as total_customers,
    count(*) filter (
        where customer_type = 'New Customer' 
    ) as new_customers,
    count(*) filter (
        where customer_type = 'Returning Customer'
    ) as returning_customers
FROM customer_classification
GROUP BY order_year
ORDER BY order_year;