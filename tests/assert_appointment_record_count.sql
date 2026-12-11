/*
Purpose:
validate that appointment volume is consistent between
the staging and intermediate models. 

Business rule:
Enriching appointments records with practice level data must
not incease or decrease the number of records.

Expected result:
Zero records returned.
*/




with staging_count as (

select
count(*) as total_staging
from {{ref('stg_appointments')}}

),

intermediate_count as (

select
count(*) as total_intermediate
from {{ref('int_appointments_enriched')}}

)

select 
s.total_staging,
i.total_intermediate
from staging_count s
cross join intermediate_count i
where s.total_staging <> i.total_intermediate