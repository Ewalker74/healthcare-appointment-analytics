/*
Purpose:
Validate that there are no negative values under appointment lead days.

Expected result:
Zero records returned
*/



select 
appointment_id,
scheduled_date,
appointment_date,
lead_days
from {{ref('int_appointments_enriched')}}
where lead_days < 0