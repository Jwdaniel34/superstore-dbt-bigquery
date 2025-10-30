{{ config(materialized='table') }}

SELECT
    Segment AS customer_segment,
    Region AS region,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Customer ID`) AS num_customers,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM {{ ref('raw_superstore') }}
GROUP BY customer_segment, region
ORDER BY total_sales DESC