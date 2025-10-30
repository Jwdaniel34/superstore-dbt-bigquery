---
# Superstore Analytics with dbt & BigQuery

## Overview

This project demonstrates building a **data modeling and transformation pipeline** for a Superstore dataset using **dbt (data build tool)** and **Google BigQuery**. It covers **raw data ingestion**, **data modeling**, and **aggregated analysis** to provide insights into sales, profit, customer segments, products, and shipping.

The goal is to showcase **modern analytics engineering practices** using SQL, dbt, and cloud data warehouses.

---

## Dataset

The project uses a **Superstore sales dataset** with the following columns:

* `Row ID` – Unique row identifier
* `Order ID` – Unique ID for each customer order
* `Order Date` – Date of the order
* `Ship Date` – Date the order was shipped
* `Ship Mode` – Customer-selected shipping mode
* `Customer ID` – Unique customer identifier
* `Customer Name` – Customer name
* `Segment` – Customer segment (e.g., Consumer, Corporate)
* `Country`, `City`, `State`, `Postal Code`, `Region` – Customer location information
* `Product ID` – Unique product identifier
* `Category` – Product category
* `Sub-Category` – Product sub-category
* `Product Name` – Product name
* `Sales` – Sales amount
* `Quantity` – Quantity sold
* `Discount` – Discount applied
* `Profit` – Profit earned

The raw CSV was uploaded to **BigQuery** in a dataset named `sales_analytics`.

---

## Tools & Technology

* **dbt (v1.11)** – Data modeling, transformations, and testing
* **BigQuery** – Cloud data warehouse for storage and query execution
* **Python (PyCharm IDE)** – Local development environment
* **Git & GitHub** – Version control

---

## Project Structure

```
superstore-dbt-bigquery/
├── models/
│   ├── raw_superstore.sql                 # Raw data model
│   ├── superstore_sales_by_category.sql   # Aggregated sales by category
│   ├── top_products.sql                   # Top-selling products
│   ├── shipping_analysis.sql              # Shipping performance analysis
│   ├── customer_segments.sql              # Customer segment analysis
├── models/schema.yml                      # Source and model definitions + tests
├── dbt_project.yml                        # dbt project configuration
├── profiles.yml                            # dbt BigQuery connection configuration
└── README.md                              # Project documentation
```

---

## Steps Completed

### 1. BigQuery Setup

* Created a dataset `sales_analytics` in BigQuery.
* Uploaded the raw Superstore CSV into a table named `raw_superstore_main`.
* Created a **service account** and JSON key file for dbt authentication.

### 2. dbt Project Initialization

* Initialized dbt project: `dbt init superstore_project`
* Configured BigQuery connection in `profiles.yml` using the service account key.
* Set project configurations, including materializations (`table`, `view`) for models.

### 3. Modeling

* Created **raw data model**: `raw_superstore.sql`
  Simple select from BigQuery table to establish dbt source.

* Built **aggregate models**:

  * `superstore_sales_by_category.sql` – Sales, profit, discounts, and orders by category & sub-category.
  * `top_products.sql` – Top-selling products by revenue and profit.
  * `shipping_analysis.sql` – Analyze shipping performance and delivery times.
  * `customer_segments.sql` – Aggregated metrics by segment and region.

* Used `ref()` to reference upstream dbt models for dependencies.

* Used **CTEs** for cleaner, modular SQL.

### 4. Schema & Testing

* Created `schema.yml` to define:

  * Sources (`raw_superstore_main`)
  * Models and columns with descriptions
  * Basic tests (`not_null`, `unique`) for key fields
* Ran `dbt test` to validate data integrity.

### 5. Materializations

* Used `table` materialization for aggregated models for performance.
* Used `view` materialization for temporary or intermediate models as needed.

### 6. GitHub Version Control

* Created a GitHub repository for project versioning and portfolio showcase.
* Added `.gitignore` to exclude sensitive files (`profiles.yml`, JSON keys).

---

## Running the Project

1. **Activate dbt profile**
   Ensure `profiles.yml` points to your BigQuery project and service account.

2. **Run dbt models**

```bash
dbt run
```

3. **Run dbt tests**

```bash
dbt test
```

4. **Check BigQuery**

* Models materialize in the `sales_analytics` dataset.
* Aggregated tables are ready for analysis or dashboards.

---

## Insights (Examples)

* `superstore_sales_by_category` reveals the most profitable categories.
* `top_products` identifies top-selling SKUs to optimize inventory.
* `shipping_analysis` highlights regions with slower delivery times.
* `customer_segments` shows which segments contribute most to revenue.

---

## Next Steps / Improvements

* Implement **incremental models** for handling streaming or daily data updates.
* Add **advanced dbt tests** (relationships, accepted values).
* Explore **dashboards** with Looker Studio or Tableau.
* Integrate **more generative analytics**, e.g., predictive sales modeling.

---

## References

* [dbt Documentation](https://docs.getdbt.com/)
* [Google BigQuery Documentation](https://cloud.google.com/bigquery/docs)
* [Kaggle Superstore Dataset](https://www.kaggle.com/datasets)

---
