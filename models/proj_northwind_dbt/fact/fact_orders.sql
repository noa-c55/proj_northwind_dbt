{{ config(materialized='table') }}

select
    order_id,
    customer_id,
    employee_id,
    shipper_id,
    order_date,
    required_date,
    shipped_date,
    freight
from {{ ref('stg_orders') }}
