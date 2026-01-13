{{ config(materialized='table') }}
select 
shipper_id, 
company_name
from {{ ref('stg_shippers') }}