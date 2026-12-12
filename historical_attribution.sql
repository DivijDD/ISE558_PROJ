{{ config(tags=['shared']) }}
-- Independent expected BU: consultant record in the RAW extract of WORK month.
select l.labor_key
from {{ ref('int_labor_monthly') }} l
left join {{ source('raw','consultant') }} c
  on c.consultant_id=l.consultant_id
 and date_trunc('month',c.extract_date)=l.work_month
where c.consultant_id is null or c.business_unit_id <> l.home_business_unit_key
