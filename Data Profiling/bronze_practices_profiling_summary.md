
# Bronze Practices — Data Profiling Summary

## Objective

Assess the quality, completeness, grain, and consistency
of the bronze practices dataset to establish downstream
transformation requirements.

## Dataset Overview

| Attribute | Description |
|---|---|
| Source table | healthcare_access.bronze.practices |
| Total source records | 10 |
| Expected grain | One row per practice ID |

## Data Quality Findings

### Duplicate Records

- No duplicate practice IDs were identified.
- The dataset satisfies the expected grain of one row
  per practice ID.

### Missing Values

No NULL or missing values were identified through the
profiling checks performed on the following fields:

- Practice ID
- Practice name
- Service line
- Region
- Active flag

### Categorical Consistency

Distinct values were reviewed for the following fields:

- Practice name
- Service line

No inconsistencies were identified during the profiling
review.

## Overall Assessment

No data quality issues were identified through the
profiling checks performed on the bronze practices dataset.

## Downstream Transformation Requirements

The profiling findings informed the following requirements
for the dbt staging layer:

- Maintain one row per practice ID.
- Preserve source data completeness.
- Retain practice attributes for downstream appointment
  enrichment.

## Automated Data Quality Validation

The dbt staging layer incorporates automated data quality
tests to validate the following:

- Practice ID uniqueness
- Practice ID completeness
- Practice name completeness

These tests support the reliability of the practices
reference dataset used in downstream appointment modeling.

## Supporting SQL

[Bronze Practices Profiling Queries](bronze_practices_profiling.sql)
