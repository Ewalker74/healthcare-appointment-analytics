
-- ============================================================
-- Bronze Patients - Data Profiling
-- ============================================================
-- Purpose: Assess source data quality, completeness,
--          grain, and categorical consistency prior
--          to downstream transformations.
--
-- Source: healthcare_access.bronze.patients
-- Expected Grain: One row per patient ID
-- ============================================================


-- 1. Source Data Review

SELECT *
FROM healthcare_access.bronze.patients;


-- 2. Record Count

SELECT COUNT(*) AS record_count
FROM healthcare_access.bronze.patients;


-- 3. Grain Validation
-- Identify patient IDs that appear more than once.

SELECT
    patient_id,
    COUNT(*) AS patient_id_count
FROM healthcare_access.bronze.patients
GROUP BY patient_id
HAVING COUNT(*) > 1;


-- 4. Missing Value Assessment
-- Identify NULL and empty values across source fields.

SELECT
    SUM(CASE WHEN patient_id IS NULL
        THEN 1 ELSE 0 END) AS patient_id_nulls,
    SUM(CASE WHEN birth_date IS NULL
        THEN 1 ELSE 0 END) AS birth_date_nulls,
    SUM(CASE WHEN sex IS NULL
        OR sex = ''
        THEN 1 ELSE 0 END) AS sex_missing,
    SUM(CASE WHEN zip_code IS NULL
        THEN 1 ELSE 0 END) AS zip_code_nulls,
    SUM(CASE WHEN preferred_language IS NULL
        OR preferred_language = ''
        THEN 1 ELSE 0 END) AS preferred_language_missing
FROM healthcare_access.bronze.patients;


-- 5. Sex Category Consistency
-- Review distinct sex values.

SELECT DISTINCT
    sex
FROM healthcare_access.bronze.patients;


-- 6. Preferred Language Consistency
-- Review distinct preferred language values.

SELECT DISTINCT
    preferred_language
FROM healthcare_access.bronze.patients;
