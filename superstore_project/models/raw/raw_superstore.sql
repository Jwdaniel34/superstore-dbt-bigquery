-- models/raw_superstore.sql
{{ config(materialized='table') }}

SELECT *
FROM `sales-analytics-project-476705.sales_analytics.raw_superstore`