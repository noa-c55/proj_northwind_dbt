{{ config(materialized='view') }}

with source as (
select
productid as product_id,
lower(productname) as product_name,
quantityperunit quantity_per_unit,
unitprice as unit_price,
discontinued as discontinued,
categoryid as category_id
from {{ ref('products') }} p
)

select *
from source