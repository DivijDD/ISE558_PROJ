-- Exactly one cumulative source extract for the current batch.
select * from {{ source('raw', 'billing_rate') }}
where extract_date = to_date('{{ var("extract_date") }}')
