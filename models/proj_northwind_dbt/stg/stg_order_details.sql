{{ config(materialized='view') }}

with source as (
select
orderid as order_id,
productid as product_id,
unitprice as unit_price,
quantity,
discount
from {{ ref('order_details') }}
)

select *
from source