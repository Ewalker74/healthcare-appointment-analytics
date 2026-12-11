/*
Purpose:
Validate the accuracy of the completed appointment flag
in the intermediate model.

Business rule:
Appointments with a status of 'Completed' must have
a flag of 1. All other appointments, including those
with a NULL status, must have a flag of 0.
The flag must not be NULL.

Expected result:
Zero records returned.

Failure indicates:
An appointment has been incorrectly classified
or has a missing completed appointment flag.
*/




select 
appointment_id,
appointment_status,
completed_appointments
from {{ref('int_appointments_enriched')}}
where 
    (appointment_status = 'Completed'
        and completed_appointments <> 1)

    or
    
    ((appointment_status <> 'Completed'
    or appointment_status is null)
    and completed_appointments <> 0)

    or completed_appointments is null


