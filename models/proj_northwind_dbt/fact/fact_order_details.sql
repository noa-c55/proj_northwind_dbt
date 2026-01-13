{{ config(materialized='table') }}

select
    order_id,
    product_id,
    unit_price,
    quantity,
    discount,
    unit_price * quantity * (1 - discount) as product_line_revenue
from {{ ref('stg_order_details') }}
