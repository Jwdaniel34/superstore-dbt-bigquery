{{ config(materialized='table') }}

SELECT
    `Ship Mode` AS ship_mode,
    Region AS region,
    AVG(DATE_DIFF(`Ship Date`, `Order Date`, DAY)) AS avg_delivery_days,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM {{ ref('raw_superstore') }}
GROUP BY ship_mode, region
ORDER BY avg_delivery_days ASC