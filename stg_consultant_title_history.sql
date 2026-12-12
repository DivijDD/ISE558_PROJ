-- Exactly one cumulative source extract for the current batch.
select * from {{ source('raw', 'consultant_title_history') }}
where extract_date = to_date('{{ var("extract_date") }}')
