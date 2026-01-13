{{ config(materialized='view') }}

with source as (
select
employeeid as employee_id,
LOWER(employeename) as employee_name,
LOWER(title) as title,
LOWER(city) as city,
LOWER(country) as country,
reportsto as reports_to
from {{ ref('employees') }}
)

select *
from source