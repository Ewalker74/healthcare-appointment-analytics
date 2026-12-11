/*
Purpose:
Validate the consistency of appointment status counts
withing the gold model.

Business rule:
The combined number of completed, cancelled and no show appointments
should not exceed total appointments for any practice and month. 

Expected result:
Zero records returned

Failure indicates:
Appointment status counts may have been inflated
or incorrectly calculated during transformation
or aggregation.
*/ 



select
practice_id,
appointment_month,
total_appointments,
completed_appointments,
cancelled_appointments,
no_show_appointments
from {{ref('fct_monthly_practice_appointments')}}
where  completed_appointments + cancelled_appointments + no_show_appointments > total_appointments