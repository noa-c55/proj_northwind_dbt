{{ config(materialized='table') }}

select
    employee_id,
    employee_name,
    title,
    city,
    country,
    reports_to
from {{ ref('stg_employees') }}
