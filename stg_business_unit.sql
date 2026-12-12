select business_unit_id, name, extract_date
from {{ source('raw', 'business_unit') }}
where extract_date = to_date('{{ var("extract_date") }}')
