
# Bronze Appointments — Data Profiling Summary

## Objective

Assess the quality, completeness, consistency, and referential
integrity of the bronze appointments dataset to establish
downstream transformation requirements.

## Dataset Overview

| Attribute | Description |
|---|---|
| Source table | healthcare_access.bronze.appointments |
| Total source records | 12,008 |
| Expected grain | One row per appointment ID |
| Earliest appointment date | January 1, 2025 |
| Latest appointment date | September 30, 2026 |

## Data Quality Findings

### Duplicate Records

- Eight appointment IDs appeared more than once.
- Further investigation confirmed that all eight duplicate
  appointment IDs represented exact duplicate records rather
  than conflicting records.

### Missing Values

Missing values were identified in the following fields:

- Scheduled date
- Appointment status

### Appointment Status Standardization

Inconsistent appointment status values were identified.

| Source Values | Standardized Value |
|---|---|
| COMPLETE, compeleted | Completed |
| Canceled, cancelled | Cancelled |
| NoShow, no show | No Show |
| NULL or empty string | NULL |

### Appointment Type Standardization

Inconsistent appointment type values were identified.

| Source Values | Standardized Value |
|---|---|
| FU, Follow-up | Follow Up |
| NEW, new patient | New Patient |
| Empty string | NULL |

### Referential Integrity

- All appointment practice IDs had a corresponding record
  in the bronze practices source.
- No unmatched practice IDs were identified.

## Downstream Transformation Requirements

The profiling findings informed the following transformation
requirements for the dbt staging layer:

- Remove exact duplicate appointment records.
- Establish one row per appointment ID.
- Preserve missing scheduled dates as NULL.
- Preserve missing appointment statuses as NULL.
- Standardize appointment status values.
- Standardize appointment type values.
- Convert empty categorical values to NULL.

## Automated Data Quality Validation

The dbt staging layer incorporates automated data quality
tests to validate the following:

- Appointment ID uniqueness
- Appointment ID completeness
- Accepted appointment status values
- Accepted appointment type values
- Referential integrity between appointments and practices

## Supporting SQL

[Bronze Appointments Profiling Queries](bronze_appointments_profiling.sql)
