{{ config(materialized='view') }}

with source as (
select 
shipperid as shipper_id, 
LOWER(companyname) as company_name
from {{ ref('shippers') }}
)

select *
from source