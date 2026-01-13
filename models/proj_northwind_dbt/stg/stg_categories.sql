{{ config(materialized='view') }}

with source as (
    select 
categoryid as category_id,
lower(categoryname) as category_name,
lower(description) as description
from {{ ref('categories') }}
)

select *
from source