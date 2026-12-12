-- Type 1 descriptors. Status/pct_complete remain available in dated RAW extracts.
select deliverable_id as deliverable_key, deliverable_id,
       project_id as project_key, name as deliverable_name, seq,
       try_to_date(substr(planned_start_date,1,10)) as planned_start_date,
       try_to_date(substr(due_date,1,10)) as due_date
from {{ ref('stg_deliverable') }}
