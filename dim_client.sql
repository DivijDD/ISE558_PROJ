-- Inferred dimension members, not fabricated client names. CSV not supplied.
select distinct client_id as client_key, client_id,
       cast(null as varchar) as client_name,
       cast(null as varchar) as billing_address,
       cast(null as varchar) as region,
       true as is_inferred
from {{ ref('stg_project') }} where client_id is not null
