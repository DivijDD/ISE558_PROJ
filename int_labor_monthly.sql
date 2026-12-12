{{ config(materialized='incremental', incremental_strategy='merge',
          unique_key='labor_key', on_schema_change='fail') }}
-- REFERENCE integration fact, not a replacement for a teammate's DataMart.
-- Grain: consultant x deliverable x work month. Input is already monthly.
-- Re-read the cumulative snapshot to capture corrections, then MERGE by grain.
with h as (
select consultant_id, deliverable_id, year_month, sum(actual_hours) as actual_hours
from {{ ref('stg_consultant_deliverable_hours') }}
group by consultant_id, deliverable_id, year_month
)
select md5(cast(h.consultant_id as varchar) || '|' ||
           cast(h.deliverable_id as varchar) || '|' || h.year_month) as labor_key,
       h.consultant_id, h.deliverable_id as deliverable_key,
       p.project_key, p.client_key, p.project_owning_business_unit_key,
       c.consultant_key, c.home_business_unit_key,
       to_date(h.year_month || '-01') as work_month,
       to_number(replace(h.year_month,'-','') || '01') as work_month_date_key,
       h.actual_hours
from h
join {{ ref('dim_deliverable') }} d on d.deliverable_id=h.deliverable_id
join {{ ref('dim_project') }} p on p.project_key=d.project_key
join {{ ref('dim_consultant') }} c
  on h.consultant_id=c.consultant_id
 and to_date(h.year_month || '-01') >= c.effective_from
 and (to_date(h.year_month || '-01') < c.effective_to or c.effective_to is null)
