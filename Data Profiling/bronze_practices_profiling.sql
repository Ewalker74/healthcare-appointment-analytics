
-- ============================================================
-- Bronze Practices - Data Profiling
-- ============================================================
-- Purpose: Assess source data quality, completeness,
--          grain, and categorical consistency prior
--          to downstream dbt transformations.
--
-- Source: healthcare_access.bronze.practices
-- Expected Grain: One row per practice ID
-- ============================================================


-- 1. Source Data Review

SELECT *
FROM healthcare_access.bronze.practices;


-- 2. Record Count

SELECT COUNT(*) AS record_count
FROM healthcare_access.bronze.practices;


-- 3. Grain Validation
-- Identify practice IDs that appear more than once.

SELECT
    practice_id,
    COUNT(*) AS practice_id_count
FROM healthcare_access.bronze.practices
GROUP BY practice_id
HAVING COUNT(*) > 1;


-- 4. Missing Value Assessment
-- Identify NULL and empty values across source fields.

SELECT
    SUM(CASE WHEN practice_id IS NULL
        THEN 1 ELSE 0 END) AS null_practice_id,
    SUM(CASE WHEN practice_name IS NULL
        OR practice_name = ''
        THEN 1 ELSE 0 END) AS practice_name_missing,
    SUM(CASE WHEN service_line IS NULL
        OR service_line = ''
        THEN 1 ELSE 0 END) AS service_line_missing,
    SUM(CASE WHEN region IS NULL
        OR region = ''
        THEN 1 ELSE 0 END) AS region_missing,
    SUM(CASE WHEN active_flag IS NULL
        OR active_flag = ''
        THEN 1 ELSE 0 END) AS active_flag_missing
FROM healthcare_access.bronze.practices;


-- 5. Practice Name Consistency
-- Review distinct practice names.

SELECT DISTINCT
    practice_name
FROM healthcare_access.bronze.practices;


-- 6. Service Line Consistency
-- Review distinct service line values.

SELECT DISTINCT
    service_line
FROM healthcare_access.bronze.practices;
