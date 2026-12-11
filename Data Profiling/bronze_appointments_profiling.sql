
-- ============================================================
-- Bronze Appointments - Data Profiling
-- ============================================================
-- Purpose: Assess source data quality, completeness,
--          consistency, and referential integrity prior
--          to downstream dbt transformations.
--
-- Source: healthcare_access.bronze.appointments
-- Expected Grain: One row per appointment ID
-- ============================================================


-- 1. Source Data Review

SELECT *
FROM healthcare_access.bronze.appointments;


-- 2. Record Count

SELECT COUNT(*) AS record_count
FROM healthcare_access.bronze.appointments;


-- 3. Grain Validation
-- Identify appointment IDs that appear more than once.

SELECT
    appointment_id,
    COUNT(*) AS appointment_id_count
FROM healthcare_access.bronze.appointments
GROUP BY appointment_id
HAVING COUNT(*) > 1;


-- 4. Exact Duplicate Assessment
-- Identify records with identical values across all fields.

SELECT
    appointment_id,
    patient_id,
    provider_id,
    practice_id,
    scheduled_date,
    appointment_date,
    appointment_status,
    appointment_type,
    COUNT(*) AS row_count
FROM healthcare_access.bronze.appointments
GROUP BY
    appointment_id,
    patient_id,
    provider_id,
    practice_id,
    scheduled_date,
    appointment_date,
    appointment_status,
    appointment_type
HAVING COUNT(*) > 1;


-- 5. Missing Value Assessment
-- Identify NULL and empty values across source fields.

SELECT
    SUM(CASE WHEN appointment_id IS NULL 
        THEN 1 ELSE 0 END) AS null_appointment_id,
    SUM(CASE WHEN patient_id IS NULL 
        THEN 1 ELSE 0 END) AS null_patient_id,
    SUM(CASE WHEN provider_id IS NULL 
        THEN 1 ELSE 0 END) AS null_provider_id,
    SUM(CASE WHEN practice_id IS NULL 
        THEN 1 ELSE 0 END) AS null_practice_id,
    SUM(CASE WHEN scheduled_date IS NULL 
        THEN 1 ELSE 0 END) AS null_scheduled_date,
    SUM(CASE WHEN appointment_date IS NULL 
        THEN 1 ELSE 0 END) AS null_appointment_date,
    SUM(CASE WHEN appointment_status IS NULL 
        OR appointment_status = ''
        THEN 1 ELSE 0 END) AS appointment_status_missing,
    SUM(CASE WHEN appointment_type IS NULL 
        OR appointment_type = ''
        THEN 1 ELSE 0 END) AS appointment_type_missing
FROM healthcare_access.bronze.appointments;


-- 6. Appointment Status Consistency
-- Review distinct appointment status values.

SELECT DISTINCT
    appointment_status
FROM healthcare_access.bronze.appointments;


-- 7. Appointment Type Consistency
-- Review distinct appointment type values.

SELECT DISTINCT
    appointment_type
FROM healthcare_access.bronze.appointments;


-- 8. Appointment Date Range
-- Identify the earliest and latest appointment dates.

SELECT
    MIN(appointment_date) AS earliest_appointment_date,
    MAX(appointment_date) AS latest_appointment_date
FROM healthcare_access.bronze.appointments;


-- 9. Referential Integrity
-- Identify appointments without a corresponding practice
-- record in the bronze practices source.

SELECT
    a.practice_id AS appointment_practice_id,
    p.practice_id AS matched_practice_id
FROM healthcare_access.bronze.appointments AS a
LEFT JOIN healthcare_access.bronze.practices AS p
    ON a.practice_id = p.practice_id
WHERE p.practice_id IS NULL;
