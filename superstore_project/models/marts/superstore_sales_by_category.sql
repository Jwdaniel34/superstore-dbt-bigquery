-- models/superstore_sales_by_category.sql
{{ config(materialized='table') }}  -- or 'view'

WITH base AS (
    SELECT
        `Category`,
        `Sub-Category`,
        `Sales`,
        `Profit`,
        `Discount`,
        `Order ID`
    FROM {{ source('superstore', 'raw_superstore') }}
)

SELECT
    `Category`,
    `Sub-Category`,
    SUM(`Sales`) AS total_sales,
    SUM(`Profit`) AS total_profit,
    AVG(`Discount`) AS avg_discount,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM base
GROUP BY `Category`, `Sub-Category`
ORDER BY total_sales DESC
