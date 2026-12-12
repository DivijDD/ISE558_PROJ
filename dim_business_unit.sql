select business_unit_id as business_unit_key,
       business_unit_id, name as business_unit_name
from {{ ref('stg_business_unit') }}
