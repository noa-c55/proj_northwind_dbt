{{ config(materialized='view') }}

with source as (
select
LOWER(customerid) as customer_id,
LOWER(companyname) as company_name,
LOWER(contactname) as contact_name,
LOWER(contacttitle) as contact_title,
LOWER(city) as city,
LOWER(country) as country
from {{ ref('customers') }} c
)

select *
from source