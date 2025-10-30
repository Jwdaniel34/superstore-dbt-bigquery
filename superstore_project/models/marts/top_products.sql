-- models/top_products.sql
{{ config(materialized='table') }}

SELECT
    `Product Name` AS product_name,
    `Category` AS category,
    `Sub-Category` AS sub_category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    COUNT(DISTINCT `Order ID`) AS num_orders
FROM {{ ref('raw_superstore') }}
GROUP BY product_name, category, sub_category
ORDER BY total_sales DESC