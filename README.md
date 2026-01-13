# Northwind Analytics Engineering Project

This project is an end-to-end analytics engineering implementation based on the classic Northwind dataset.
It demonstrates how to transform raw transactional data into a clean, tested, and BI-ready analytical model
using dbt and dimensional modeling best practices.

The final output is designed to be consumed by Power BI for business analysis and reporting.

---

## Tech Stack

- dbt (data modeling, testing, and transformations)
- PostgreSQL (data warehouse)
- Power BI (downstream analytics & dashboards)
- Git & GitHub (version control)

---

## Project Architecture

The project follows a layered analytics architecture:

Sources -> STG (Views) -> DIM (Tables) -> FACT (Tables)

Each layer has a clear responsibility and purpose.

### Staging Layer (STG)
- Cleans and standardizes raw source data
- Renames columns and applies basic transformations
- Performs data quality validation (primary keys, foreign keys, value checks)
- Materialized as views

### Dimension Layer (DIM)
- Represents core business entities such as customers, products, employees, and shippers
- Contains descriptive and relatively stable attributes
- Designed to support analytical joins
- Materialized as tables

### Fact Layer (FACT)
- Represents transactional and event-level data
- Contains numerical measures such as revenue and freight
- Built at two different grains:
  - Order level
  - Order line (product-level) grain
- Designed for analytical queries and BI tools
- Materialized as tables

---

## Data Model

### Dimensions
- dim_customers
- dim_products
- dim_employees (including organizational hierarchy via self-reference)
- dim_categories
- dim_shippers

### Fact Tables
- fact_order_items  
  Grain: one product per order  
  Includes calculated measures such as product-level revenue.

- fact_orders  
  Grain: one row per order  
  Includes order-level attributes such as freight cost and dates.

The model follows a star schema design with two fact tables at different grains.

---

## Data Quality & Testing

Data quality is enforced at every layer using dbt tests:

- STG: primary keys, foreign keys, and value validation
- DIM: entity integrity and hierarchical relationships
- FACT: referential integrity and grain enforcement

Both built-in dbt tests and dbt_utils are used to ensure reliability and maintainability.

All models pass dbt test successfully.

---

## Setup Instructions

To run this dbt project locally, follow these steps:

1. Database Setup  
Install PostgreSQL and pgAdmin (if not already installed).  
Create a new PostgreSQL database.  
The project uses "northwind" by default, but any database name will work.

2. Configure dbt Profile  
Update your profiles.yml file (typically located at ~/.dbt/profiles.yml) with the following configuration:

proj_northwind_dbt:
  target: dev
  outputs:
    dev:
      type: postgres
      host: localhost
      user: postgres
      password: your_password
      port: 5432
      dbname: northwind
      schema: public

Make sure to replace your_password with your local PostgreSQL password.

3. Run the Project  
Navigate to the root directory of this project and run the following commands:

dbt seed  
dbt run  
dbt test  

---

## BI & Analytics

The final dimensional and fact tables are designed for direct consumption by Power BI.

Typical analyses supported by this model include:


The BI layer focuses purely on analysis, with all heavy transformations handled upstream in dbt.

---

## Notes

This project emphasizes:
- Clear separation of concerns between layers
- Minimal duplication of logic
- Thoughtful data quality testing
- BI-first data modeling

It is intended as both a learning project and a portfolio-ready example of analytics engineering best practices.