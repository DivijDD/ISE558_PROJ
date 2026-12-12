select
    md5(cast(s.consultant_id as varchar) || '|' ||
        to_char(cast(s.dbt_valid_from as date), 'YYYY-MM-DD')) as consultant_key,
    s.consultant_id,
    c.first_name || ' ' || c.last_name as consultant_name,
    c.email,
    c.contact,
    c.current_title_id as current_title_key,
    s.business_unit_id as home_business_unit_key,
    cast(s.dbt_valid_from as date) as effective_from,
    cast(s.dbt_valid_to as date) as effective_to,
    s.dbt_valid_to is null as is_current
from {{ ref('snap_consultant') }} s
join {{ ref('stg_consultant') }} c
  on c.consultant_id = s.consultant_id
