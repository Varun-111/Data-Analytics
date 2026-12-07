
WITH customer_rfm AS (
    SELECT
        customer_id,
        customer_name,
        MAX(order_date) AS last_purchase_date,
        COUNT(DISTINCT order_id) AS frequency,
        SUM(sales) AS monetary,
        SUM(profit) AS customer_profit
    FROM sales_raw
    GROUP BY customer_id, customer_name
),

rfm_scores AS (
    SELECT
        customer_id,
        customer_name,
        (SELECT MAX(order_date) FROM sales_raw)
            - last_purchase_date AS recency_days,
        frequency,
        monetary,
        customer_profit,

        NTILE(5) OVER (
            ORDER BY last_purchase_date ASC
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS monetary_score

    FROM customer_rfm
),

customer_segments AS (
    SELECT *,
        CASE
            WHEN recency_score >= 4
             AND frequency_score >= 4
             AND monetary_score >= 4
                THEN 'Champions'

            WHEN recency_score >= 3
             AND frequency_score >= 4
                THEN 'Loyal Customers'

            WHEN recency_score >= 4
             AND frequency_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'

            WHEN recency_score = 5
             AND frequency_score = 1
                THEN 'Recent Customers'

            WHEN recency_score <= 2
             AND frequency_score >= 3
                THEN 'At Risk'

            WHEN recency_score <= 2
             AND frequency_score <= 2
                THEN 'Hibernating'

            ELSE 'Needs Attention'
        END AS customer_segment
    FROM rfm_scores
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(SUM(customer_profit), 2) AS total_profit,
    ROUND(
        SUM(customer_profit) * 100.0 /
        NULLIF(SUM(monetary), 0), 2
    ) AS profit_margin_pct
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_customers DESC;
