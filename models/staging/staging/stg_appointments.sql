select distinct
    appointment_id,
    patient_id,
    provider_id,
    practice_id,
    scheduled_date,
    appointment_date,

    case
        when lower(trim(appointment_status)) in 
            ('complete', 'compeleted', 'completed')
        then 'Completed'

        when lower(trim(appointment_status)) in 
            ('canceled', 'cancelled')
        then 'Cancelled'

        when lower(trim(appointment_status)) in 
            ('noshow', 'no show')
        then 'No Show'

        when trim(appointment_status) = '' then null

        else appointment_status
    end as appointment_status,

    case
        when lower(trim(appointment_type)) in 
            ('fu', 'follow-up', 'follow up')
        then 'Follow Up'

        when lower(trim(appointment_type)) in 
            ('new', 'new patient')
        then 'New Patient'

        when trim(appointment_type) = '' then null

        else appointment_type
    end as appointment_type
from {{source('bronze', 'appointments')}}
;