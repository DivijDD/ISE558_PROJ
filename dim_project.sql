-- Type 1 descriptors. Historical status belongs in a dated fact from RAW history.
select project_id as project_key, project_id, name as project_name,
       type as contract_type, status as project_status,
       client_id as client_key, business_unit_id as project_owning_business_unit_key,
       try_to_date(substr(entered_date,1,10)) as entered_date,
       try_to_date(substr(planned_start_date,1,10)) as planned_start_date,
       try_to_date(substr(planned_end_date,1,10)) as planned_end_date,
       fixed_price_amount, estimated_budget, planned_hours, project_size
from {{ ref('stg_project') }}
