{{ config(materialized='table') }}

select
    customer_id,
    company_name,
    contact_name,
    contact_title,
    city
    country
from {{ ref('stg_customers') }}
