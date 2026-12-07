WITH customer_first_purchase AS (
    SELECT
        customer_id,
        MIN(order_date) as first_order_date,
        EXTRACT(YEAR FROM MIN(order_date))::INT as cohort_year
    FROM sales_raw
    GROUP BY customer_id
),

customer_year_activity AS (
    SELECT DISTINCT
        customer_id,
        EXTRACT(YEAR FROM order_date)::INT as activity_year
    FROM sales_raw
),

cohort_activity AS (
    SELECT 
        fp.cohort_year,
        cya.activity_year,
        COUNT(DISTINCT cya.customer_id) AS active_customers
    FROM customer_first_purchase fp
    JOIN customer_year_activity cya
        ON fp.customer_id = cya.customer_id
    GROUP BY 
        fp.cohort_year,
        cya.activity_year
),

cohort_sizes AS (
    SELECT
        cohort_year,
        COUNT(*) as cohort_size
    FROM customer_first_purchase
    GROUP BY cohort_year
)

SELECT 
    ca.cohort_year,
    ca.activity_year,
    ca.activity_year - ca.cohort_year AS years_since_first_purchase,
    ca.active_customers,
    cs  .cohort_size,
    ROUND( 
        ca.active_customers * 100.0 / 
        NULLIF(cs.cohort_size, 0), 2
    ) AS retention_pct
FROM cohort_activity ca
JOIN cohort_sizes cs
    ON ca.cohort_year = cs.cohort_year
ORDER BY
    ca.cohort_year,
    ca.activity_year;