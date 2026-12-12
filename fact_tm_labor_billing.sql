{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key='billing_fact_key',
    on_schema_change='fail',
    schema='MARTS',
    tags=['finance']
) }}

-- Grain: one row per consultant x deliverable x work month, T&M projects only.
-- Built on the team's int_labor_monthly, which already joins the Type 2
-- dim_consultant on the work month, so each row matches one consultant version.
-- Labor billing = actual_hours x billing_rate. It is billing value, not invoiced revenue.

with labor as (
    select * from {{ ref('int_labor_monthly') }}
), projects as (
    select p.project_key, p.project_id, sp.type as project_type
    from {{ ref('dim_project') }} p
    join {{ ref('stg_project') }} sp on sp.project_id = p.project_id
), title_history as (
    select * from {{ ref('stg_consultant_title_history') }}
), rates as (
    select * from {{ ref('stg_billing_rate') }}
)
select
    l.labor_key                                   as billing_fact_key,
    l.work_month_date_key,
    l.consultant_key,
    l.deliverable_key,
    l.project_key,
    l.client_key,
    l.project_owning_business_unit_key,
    h.title_id                                    as billing_title_id,
    cast(l.actual_hours as number(18, 4))         as actual_hours,
    cast(r.rate as number(18, 4))                 as billing_rate,
    cast(l.actual_hours as number(18, 4))
      * cast(r.rate as number(18, 4))             as labor_billing_amount
from labor l
join projects p
    on p.project_key = l.project_key
left join title_history h
    on h.consultant_id = l.consultant_id
   and l.work_month >= to_date(substr(h.start_date,1,10))
   and (h.end_date is null or l.work_month < to_date(substr(h.end_date,1,10)))
left join rates r
    on r.project_id = p.project_id
   and r.title_id = h.title_id
where p.project_type = 'TIME_AND_MATERIALS'
