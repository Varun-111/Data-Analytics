-- RFM stands for:
-- Metric	            Meaning	                                    Business question
-- Recency	       How recently did the customer purchase?	    Who purchased recently?
-- Frequency	   How often did the customer purchase?	        Who purchases frequently?
-- Monetary	       How much did the customer spend?	            Who generates the most revenue?

-- Calculate Recency, Frequency and Monetary values
WITH customer_rfm AS (
    SELECT 
        customer_id,
        customer_name,
        MAX(order_date) AS last_purchase_date,
        COUNT(Distinct order_id) AS frequency,
        SUM(sales) AS monetary
    FROM sales_raw
    GROUP BY customer_id, customer_name
)

SELECT 
    customer_id,
    customer_name,
    last_purchase_date,
    (SELECT MAX(order_date) FROM sales_raw) - last_purchase_date AS recency_days,
    frequency,
    ROUND(monetary, 2) AS monetary
FROM customer_rfm
ORDER BY recency_days ASC;