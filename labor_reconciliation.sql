{{ config(tags=['shared']) }}
select 1 as failure
where (select count(*) from {{ ref('int_labor_monthly') }}) <>
      (select count(*) from (select distinct consultant_id,deliverable_id,year_month
       from {{ ref('stg_consultant_deliverable_hours') }}))
   or abs(coalesce((select sum(actual_hours) from {{ ref('int_labor_monthly') }}),0)
        - coalesce((select sum(actual_hours) from {{ ref('stg_consultant_deliverable_hours') }}),0)) > 0.000001
