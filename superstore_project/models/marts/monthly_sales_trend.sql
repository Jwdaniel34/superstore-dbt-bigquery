-- models/monthly_sales_trend.sql
{{ config(materialized='table') }}

SELECT
    EXTRACT(YEAR FROM `Order Date`) AS year,
    EXTRACT(MONTH FROM `Order Date`) AS month,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM {{ ref('raw_superstore') }}
GROUP BY year, month
ORDER BY year, month