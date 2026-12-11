/*
Purpose:
Validate that the gold layer has one row per practice per month

Expected result:
Zero recrds returned. 

*/



select 
practice_id,
appointment_month,
count(*) as record_count
from {{ref('fct_monthly_practice_appointments')}}
group by practice_id,appointment_month
having count(*) > 1