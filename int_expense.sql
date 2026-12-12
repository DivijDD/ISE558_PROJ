{{ config(materialized='incremental', incremental_strategy='merge',
          unique_key='expense_key', on_schema_change='fail') }}
-- Reference integration fact. Grain: one source expense business ID.
select e.id as expense_key, p.project_key, p.client_key,
       p.project_owning_business_unit_key,
       e.deliverable_id as deliverable_key,
       try_to_date(substr(e.date,1,10)) as expense_date,
       to_number(replace(substr(e.date,1,10),'-','')) as expense_date_key,
       e.amount as expense_amount
from {{ ref('stg_expense') }} e
join {{ ref('dim_project') }} p on p.project_id=e.project_id
