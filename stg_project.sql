select *
from {{ source('raw', 'project') }}
where extract_date = to_date('{{ var("extract_date") }}')
