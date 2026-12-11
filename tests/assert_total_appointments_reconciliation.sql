
/*
Purpose:
Validate that total appointment volume is consistent
between the intermediate and gold models.

Business rule:
Total appointments must not be lost or inflated during aggregation


Expected result:
Zero records returned

Failure indicates:
A discrepancy in appointment volume between intermediate and gold models.
*/



with total_appointments_int as (

select
sum(total_appointments) as total_appointments
from {{ref('int_appointments_enriched')}}

),


total_appointments_fct as (

select
sum(total_appointments) as total_appointments
from {{ref('fct_monthly_practice_appointments')}}

)

select
i.total_appointments as intermediate_total,
f.total_appointments as gold_total
from  total_appointments_int i
cross join total_appointments_fct f
where i.total_appointments <> f.total_appointments


