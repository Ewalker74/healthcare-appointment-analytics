select 
a1.appointment_id,
a1.patient_id,
a1.provider_id,
a1.scheduled_date,
a1.appointment_date,
a1.practice_id,
p1.practice_name,
p1.service_line,
a1.appointment_status,
a1.appointment_type,
1 as total_appointments,

case
    when a1.appointment_status = 'Completed' then 1
    else 0
end as completed_appointments,

case 
    when a1.appointment_status = 'Cancelled' then 1
    else 0
end as cancelled_appointments,

case
    when a1.appointment_status = 'No Show' then 1
    else 0
end as no_show_appointments,

case 
    when a1.appointment_type = 'New Patient' then 1
    else 0
end as new_patient_appointments,

date_diff(a1.appointment_date, a1.scheduled_date) as lead_days

from {{ ref('stg_appointments')}} a1
left join {{ ref('stg_practices')}} p1
    on a1.practice_id = p1.practice_id
