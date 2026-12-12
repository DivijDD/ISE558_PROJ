-- Fixed, documented calendar includes source dates extending into 2026.
with days as (
select dateadd(day, row_number() over(order by seq4()) - 1, '2020-01-01'::date)::date as full_date
from table(generator(rowcount => 4018))
)
select to_number(to_char(full_date,'YYYYMMDD')) as date_key, full_date,
       year(full_date) as year, quarter(full_date) as quarter,
       month(full_date) as month_number, monthname(full_date) as month_name,
       day(full_date) as day_of_month,
       dayofweekiso(full_date) <= 5 as is_weekday,
       full_date = last_day(full_date) as is_month_end
from days where full_date < '2031-01-01'::date
