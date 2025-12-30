create table if not exists lucky-wall-480513-b1.reporting_db.all_dates (
date_column DATE
)

insert into lucky-wall-480513-b1.reporting_db.all_dates (date_column)
select 
date_add('2015-01-01', interval n day) as date_column
from
unnest(generate_array(0, date_diff('2024-12-31','2015-01-01', day))) as n

select * from lucky-wall-480513-b1.reporting_db.all_dates
limit 50