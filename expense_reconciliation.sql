{{ config(tags=['shared']) }}
select 1 as failure
where (select count(*) from {{ ref('int_expense') }}) <>
      (select count(*) from {{ ref('stg_expense') }})
   or abs(coalesce((select sum(expense_amount) from {{ ref('int_expense') }}),0)
        - coalesce((select sum(amount) from {{ ref('stg_expense') }}),0)) > 0.000001
