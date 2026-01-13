{{ config(materialized='table') }}
select
    product_id,
    product_name,
    quantity_per_unit,
    unit_price,
    discontinued,
    category_id
from {{ ref('stg_products') }}
