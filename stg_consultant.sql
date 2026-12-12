select consultant_id, first_name, last_name, email, contact,
       business_unit_id, current_title_id, extract_date
from {{ source('raw', 'consultant') }}
where extract_date = to_date('{{ var("extract_date") }}')
