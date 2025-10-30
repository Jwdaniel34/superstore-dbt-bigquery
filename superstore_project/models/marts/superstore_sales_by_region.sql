-- models/superstore_sales_by_region.sql
{{ config(materialized='table') }}

SELECT
    Region AS region,
    State AS state,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    AVG(Discount) AS avg_discount,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM {{ ref('raw_superstore') }}
GROUP BY region, state
ORDER BY total_sales DESC