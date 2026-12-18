# Healthcare Appointment Analytics Project

## Project Overview

This project focuses on building an end-to-end data pipeline using Databricks, SQL, dbt, and Power BI to analyze healthcare appointment activity.

The goal was to take raw appointment data, clean and transform it, and create a reporting-ready dataset to analyze appointment volume, scheduling lead times, and performance across practices and service lines.

This project follows a medallion architecture, with data processed through bronze, silver, and gold layers. dbt was used to manage data transformations, model dependencies, and automated data quality testing within Databricks.

**Note:** All data used in this project is synthetic and does not contain actual patient information.

## Tools Used

* Databricks Free Edition
* SQL
* dbt
* GitHub
* Power BI Desktop

## Data Pipeline Architecture

![Data Pipeline Architecture](pipeline-architecture.png)

## Data Pipeline

### Bronze Layer – Data Profiling

The Bronze layer contains the raw appointment and practice data. Initial profiling was performed using SQL in Databricks to understand the datasets and identify potential data quality issues before developing the transformation models.

The appointments dataset contained 12,008 records. Profiling identified eight duplicate appointment IDs, missing values, and inconsistent appointment status and type values.

The practices dataset contained 10 records, with no duplicate practice IDs or missing values identified during profiling.

The findings from this process were used to determine the transformations and data quality checks needed in the downstream dbt models.

[View Data Profiling SQL and Findings](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/Data%20Profiling)

### Silver Layer – Staging Models

The staging models were developed using dbt to clean and standardize the raw source data.

* Removed duplicate appointment records.
* Standardized appointment statuses and types.
* Converted blank values to NULL where appropriate.
* Prepared practice reference data for downstream transformations.
* Implemented data quality tests to validate the staging models.

The staging models were materialized as views in Databricks.

[View dbt Staging Models](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/staging)

### Silver Layer – Intermediate Model

The intermediate model was developed to enrich the appointment data and prepare it for aggregation.

* Joined appointments to the practices staging model to include practice names and service lines.
* Created flags for completed, cancelled, no-show, and new patient appointments.
* Calculated scheduling lead days between the scheduled date and appointment date.
* Maintained the expected grain of one record per appointment ID.

The intermediate model was materialized as a view in Databricks.

[View dbt Intermediate Model](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/intermediate)

### Gold Layer – Monthly Appointments Mart

The Gold layer contains the final reporting dataset, with appointment data aggregated by month and practice.

The mart includes appointment counts by status, new patient appointments, and scheduling lead-day metrics. Total lead days and valid record counts were retained to allow accurate average calculations in Power BI.

The Gold model was materialized as a table in Databricks to provide a reporting-ready dataset.

[View dbt Gold Model](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/marts)

## dbt Model Dependencies and Data Lineage

The dbt models were developed using the `source()` and `ref()` functions to establish dependencies between the raw source data, staging models, intermediate model, and final reporting mart.

This allows dbt to determine the appropriate order in which the models should be executed and provides visibility into how data flows throughout the pipeline.

![dbt Data Lineage](Documentation/dbt-lineage.png)

## Data Quality and Validation

A total of 23 automated data quality tests were developed using a combination of generic YAML-based tests and custom SQL tests in dbt.

Data quality checks were implemented throughout the pipeline to validate:

* Uniqueness and completeness of key identifiers.
* Accepted appointment status and type values.
* Referential integrity between appointments and practices.
* Record count consistency between staging and intermediate models.
* Accuracy of calculated appointment flags.
* Non-negative scheduling lead days.
* Expected table grain.
* Consistency of appointment counts following aggregation.

The generic tests were defined within the YAML files associated with each model layer. Custom SQL tests were developed to perform additional validation of business logic and reporting metrics.

The `dbt build` command was used to execute the models and their associated data quality tests.

All four models and 23 data quality tests completed successfully with no errors or warnings.

![dbt Build Results](Documentation/dbt-build-results.png)

### Generic dbt Data Quality Tests

A total of 17 generic data quality tests were defined across the staging, intermediate, and gold models.

* [Staging Model Tests](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/models/staging/staging/staging.yml)
* [Intermediate Model Tests](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/models/intermediate/intermediate.yml)
* [Gold Model Tests](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/models/marts/marts.yml)

### Custom SQL Data Quality Tests

Six custom SQL tests were developed to validate business logic, maintain the expected model grain, and ensure consistency across the pipeline layers.

* [Appointment Record Count Validation](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_appointment_record_count.sql)
* [Completed Appointment Flag Validation](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_completed_appointment_flag.sql)
* [Non-Negative Scheduling Lead Days](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_non_negative_lead_days.sql)
* [Monthly Practice Grain Validation](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_monthly_practice_grain.sql)
* [Total Appointment Reconciliation](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_total_appointments_reconciliation.sql)
* [Appointment Status Totals Validation](https://github.com/Ewalker74/healthcare-appointment-analytics/blob/main/tests/assert_appointment_status_totals.sql)

## Version Control

GitHub was used to manage the development of the dbt models, configuration files, and data quality tests.

Development was performed independently on a separate branch, with changes committed throughout the development process. A pull request was created to review and merge the completed changes into the main branch.

![GitHub Pull Request](Documentation/github-pull-request.png)

## Power BI Dashboard

The reporting data was used to develop an interactive Appointment Performance dashboard in Power BI.

The dashboard includes total appointments, completion rate, cancellation rate, no-show rate, new patient rate, and average scheduling lead days.

Additional visuals show appointment volume by service line and monthly performance trends. Users can filter the report by year, month, and service line.

### Dashboard Preview

![Appointment Performance Dashboard](Dashboard/appointment-performance-dashboard.png)# Healthcare Appointment Analytics Project

## Project Overview

This project focuses on building an end-to-end data pipeline using Databricks, SQL, dbt, and Power BI to analyze healthcare appointment activity.

The goal was to take raw appointment data, clean and transform it, and create a reporting-ready dataset to analyze appointment volume, scheduling lead times, and performance across practices and service lines.

This project follows a medallion architecture, with data processed through bronze, silver, and gold layers. dbt was used to manage data transformations, model dependencies, and automated data quality testing within Databricks.

**Note:** All data used in this project is synthetic and does not contain actual patient information.

## Tools Used

* Databricks Free Edition
* SQL
* dbt
* GitHub
* Power BI Desktop

## Data Pipeline Architecture

![Data Pipeline Architecture](pipeline-architecture.png)

## Data Pipeline

### Bronze Layer – Data Profiling

The Bronze layer contains the raw appointment and practice data. Initial profiling was performed using SQL in Databricks to understand the datasets and identify potential data quality issues before developing the transformation models.

The appointments dataset contained 12,008 records. Profiling identified eight duplicate appointment IDs, missing values, and inconsistent appointment status and type values.

The practices dataset contained 10 records, with no duplicate practice IDs or missing values identified during profiling.

The findings from this process were used to determine the transformations and data quality checks needed in the downstream dbt models.

[View Data Profiling SQL and Findings](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/Data%20Profiling)

### Silver Layer – Staging Models

The staging models were developed using dbt to clean and standardize the raw source data.

* Removed duplicate appointment records.
* Standardized appointment statuses and types.
* Converted blank values to NULL where appropriate.
* Prepared practice reference data for downstream transformations.
* Implemented data quality tests to validate the staging models.

The staging models were materialized as views in Databricks.

[View dbt Staging Models](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/staging)

### Silver Layer – Intermediate Model

The intermediate model was developed to enrich the appointment data and prepare it for aggregation.

* Joined appointments to the practices staging model to include practice names and service lines.
* Created flags for completed, cancelled, no-show, and new patient appointments.
* Calculated scheduling lead days between the scheduled date and appointment date.
* Maintained the expected grain of one record per appointment ID.

The intermediate model was materialized as a view in Databricks.

[View dbt Intermediate Model](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/intermediate)

### Gold Layer – Monthly Appointments Mart

The Gold layer contains the final reporting dataset, with appointment data aggregated by month and practice.

The mart includes appointment counts by status, new patient appointments, and scheduling lead-day metrics. Total lead days and valid record counts were retained to allow accurate average calculations in Power BI.

The Gold model was materialized as a table in Databricks to provide a reporting-ready dataset.

[View dbt Gold Model](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/models/marts)

## dbt Model Dependencies and Data Lineage

The dbt models were developed using the `source()` and `ref()` functions to establish dependencies between the raw source data, staging models, intermediate model, and final reporting mart.

This allows dbt to determine the appropriate order in which the models should be executed and provides visibility into how data flows throughout the pipeline.

![dbt Data Lineage](Documentation/dbt-lineage.png)

## Data Quality and Validation

A total of 23 automated data quality tests were developed using a combination of generic YAML-based tests and custom SQL tests in dbt.

Data quality checks were implemented throughout the pipeline to validate:

* Uniqueness and completeness of key identifiers.
* Accepted appointment status and type values.
* Referential integrity between appointments and practices.
* Record count consistency between staging and intermediate models.
* Accuracy of calculated appointment flags.
* Non-negative scheduling lead days.
* Expected table grain.
* Consistency of appointment counts following aggregation.

The generic tests were defined within the YAML files associated with each model layer. Custom SQL tests were developed to perform additional validation of business logic and reporting metrics.

The `dbt build` command was used to execute the models and their associated data quality tests.

All four models and 23 data quality tests completed successfully with no errors or warnings.

![dbt Build Results](Documentation/dbt-build-results.png)

[View Custom SQL Data Quality Tests](https://github.com/Ewalker74/healthcare-appointment-analytics/tree/main/tests)

## Version Control

GitHub was used to manage the development of the dbt models, configuration files, and data quality tests.

Development was performed independently on a separate branch, with changes committed throughout the development process. A pull request was created to review and merge the completed changes into the main branch.

![GitHub Pull Request](Documentation/github-pull-request.png)

## Power BI Dashboard

The reporting data was used to develop an interactive Appointment Performance dashboard in Power BI.

The dashboard includes total appointments, completion rate, cancellation rate, no-show rate, new patient rate, and average scheduling lead days.

Additional visuals show appointment volume by service line and monthly performance trends. Users can filter the report by year, month, and service line.

### Dashboard Preview

![Appointment Performance Dashboard](Dashboard/appointment-performance-dashboard.png)
