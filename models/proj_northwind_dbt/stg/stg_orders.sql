{{ config(materialized='view') }}

with source as (
select
orderid as order_id,
LOWER(customerid) as customer_id,
employeeid as employee_id,
orderdate as order_date,
requireddate as required_date,
shippeddate as shipped_date,
shipperid as shipper_id,
freight
from {{ ref('orders') }}
)

select *
from source