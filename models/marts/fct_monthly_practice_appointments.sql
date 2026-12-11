

{{ config(materialized='table') }}

select 
cast(date_trunc('month', appointment_date) as date) as appointment_month,
year(appointment_date) as appointment_year,
date_format(appointment_date,'MMMM') as appointment_month_name,
month(appointment_date) as appointment_month_number,
CONCAT(
    YEAR(appointment_date),
    '-Q',
    QUARTER(appointment_date)
) AS appointment_year_quarter,
practice_id,
practice_name,
service_line,
sum(total_appointments) as total_appointments,
sum(completed_appointments) as completed_appointments,
sum(cancelled_appointments) as cancelled_appointments,
sum(no_show_appointments) as no_show_appointments,
sum(new_patient_appointments) as new_patient_appointments,
sum(lead_days) as total_lead_days,
count(lead_days) as lead_days_count
from {{ref('int_appointments_enriched')}}
group by 
    appointment_month,
    appointment_year,
    appointment_month_name,
    appointment_month_number,
    appointment_year_quarter,
    practice_id,
    practice_name,
    service_line