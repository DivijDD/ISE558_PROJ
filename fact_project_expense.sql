{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='expense_fact_key',
    on_schema_change='fail',
    schema='MARTS',
    tags=['finance']
) }}

-- Grain: one row per source expense ID.
-- Built on the team's int_expense. BU = project-owning business unit;
-- no consultant or booking unit is inferred. Expenses only, no salary.

select
    md5(cast(e.expense_key as varchar))           as expense_fact_key,
    e.expense_key                                 as expense_id,
    e.expense_date_key,
    e.project_key,
    e.deliverable_key,
    e.client_key,
    e.project_owning_business_unit_key,
    cast(e.expense_amount as number(18, 4))       as expense_amount
from {{ ref('int_expense') }} e
