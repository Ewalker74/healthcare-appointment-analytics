
select 
practice_id,
practice_name,
service_line,
region,
active_flag
from {{source('bronze','practices')}}
