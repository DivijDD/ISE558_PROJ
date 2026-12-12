{% snapshot snap_consultant %}
{{ config(target_schema='SNAPSHOTS', unique_key='consultant_id',
          strategy='check', check_cols=['business_unit_id'],
          updated_at='effective_date') }}
-- Only business unit creates versions. Email is deliberately NOT snapshotted.
select consultant_id, business_unit_id,
       cast(date_trunc('month', extract_date) as timestamp_ntz) as effective_date
from {{ ref('stg_consultant') }}
{% endsnapshot %}
