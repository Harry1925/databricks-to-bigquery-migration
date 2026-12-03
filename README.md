# Databricks to Google BigQuery Migration

## Project Overview

This project demonstrates an end-to-end e-commerce data migration from **Databricks to Google BigQuery** using PySpark, Delta Lake, CSV export, and BigQuery.

The objective is to ingest raw datasets, perform data quality validation, transform and join the datasets, and migrate the final business-ready data into Google BigQuery.

## Architecture

```mermaid
flowchart TD
    A[Customers CSV] --> B[Databricks]
    C[Products CSV] --> B
    D[Orders CSV] --> B
    B --> E[PySpark DataFrames]
    E --> F[Data Quality Validation]
    F --> G[Transformations and Joins]
    G --> H[Delta Table: sales]
    H --> I[CSV Export]
    I --> J[Google BigQuery]
    J --> K[Sales Table]
    K --> L[Migration Validation]
```

## Technology Stack

- **Databricks:** Cloud data engineering environment
- **PySpark:** Data ingestion, validation and transformation
- **Delta Lake:** Reliable table storage
- **Google BigQuery:** Destination data warehouse
- **SQL:** Data validation and analytical queries
- **GitHub:** Project documentation and version control

## Dataset Description

The project uses three sample e-commerce datasets:

| Dataset | Description |
|---|---|
| customers.csv | Customer information |
| products.csv | Product details and pricing |
| orders.csv | Order and transaction information |

The datasets contain 26 sample records in total, including 12 orders.

## Project Workflow

### 1. Databricks Environment Setup
- Created a Databricks workspace.
- Created the `ecommerce` schema.
- Created a managed volume named `ecommerce_raw`.
- Uploaded the three CSV datasets.

### 2. Data Ingestion
- Loaded CSV files into PySpark DataFrames.
- Inspected schemas and data types.

### 3. Data Quality Validation
- Checked referential integrity between orders and customers.
- Checked referential integrity between orders and products.
- Identified invalid references using PySpark left anti joins.

Both referential integrity checks returned zero invalid records.

### 4. Data Transformation
- Joined customers, products and orders.
- Created a business-ready sales dataset.
- Calculated total revenue.

**Revenue calculation:**

`total_revenue = quantity * unit_price`

### 5. Delta Table Creation

Saved the transformed dataset as a Delta table:

`workspace.ecommerce.sales`

### 6. Data Migration

- Exported the Delta table into CSV format.
- Downloaded the exported CSV file.
- Created a destination dataset in BigQuery.
- Loaded the CSV into the BigQuery `sales` table.

### 7. Migration Validation

Validated the destination table using BigQuery SQL queries.

## Migration Results

| Metric | Result |
|---|---:|
| Total orders migrated | 12 |
| Total quantity | 18 |
| Total revenue | 183,400 |
| Invalid customer references | 0 |
| Invalid product references | 0 |
| NULL values in transformed dataset | 0 |

## BigQuery Validation Queries

### Record Count

```sql
SELECT COUNT(*) AS total_records
FROM `databricks-bigquery-migration.ecommerce_dataset.sales`;
```

### Business-Level Validation

```sql
SELECT
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    SUM(total_revenue) AS total_revenue
FROM `databricks-bigquery-migration.ecommerce_dataset.sales`;
```

## Migration Approach

This proof of concept uses a CSV-based migration approach:

**Databricks Delta Table → CSV Export → BigQuery Table**

The project demonstrates data extraction, transformation, loading and destination validation. It does not implement a direct automated Databricks-to-BigQuery connector.

## Future Enhancements

- Implement automated data transfer.
- Explore incremental data loading.
- Implement scheduled ETL workflows.
- Add source-to-target schema validation.
- Extend the project to larger datasets.
- Add automated migration monitoring.

## Conclusion

This project demonstrates practical data engineering concepts, including data ingestion, data quality validation, PySpark transformations, Delta Lake storage, cloud data migration and SQL-based validation using Google BigQuery.

**Project Status:** Core migration proof of concept completed.
