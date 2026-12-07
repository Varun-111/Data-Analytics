WITH  customer_segments as (
    SELECT 
        customer_id, 
        CASE 
            WHEN SUM(profit) < 0 THEN 'LOSS-MAKING'
            WHEN SUM(profit) > 0 THEN 'PROFIT-MAKING'
            ELSE 'BREAK-EVEN'
        END as profit_status
    FROM sales_raw
    GROUP BY customer_id
),
segment_customer_counts as (
    SELECT
        profit_status,
        COUNT(*) as total_customers
    FROM customer_segments
    GROUP BY profit_status
)
SELECT
    profit_status,
    total_customers,
    ROUND(
        total_customers * 100.0 / NULLIF(SUM(total_customers) OVER() , 0), 2
    ) as customer_percentage
FROM segment_customer_counts
ORDER BY total_customers DESC;