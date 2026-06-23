# Project Verification Screenshots

This directory is designated to store screenshots validating the execution of the SQL scripts against an Oracle Database instance.

## Execution Order Guidelines

To capture clean and valid test execution screenshots, execute the files in your SQL workspace in the following order:

1. **Schema Deployment (`schema.sql`)**: 
   - Execute to build tables and base structures.
   - *Screenshot capture suggestion*: The output grid/log showing tables successfully created.

2. **Constraints Application (`constraints.sql`)**:
   - Run to add indexes, checks, and foreign key relations.
   - *Screenshot capture suggestion*: DDL success logs showing ALTER statements completed.

3. **Data Ingestion (`insert_data.sql`)**:
   - Populate tables.
   - *Screenshot capture suggestion*: Query logs confirming 20 customers, 10 packages, etc., successfully inserted and committed.

4. **Views Compilation (`views.sql`)**:
   - Compile views for encapsulation.
   - *Screenshot capture suggestion*: Database object tree displaying views created.

5. **Query Executions (`queries.sql`)**:
   - Run the analytical and operational queries.
   - *Screenshot capture suggestion*: Result tables showing output data grids (e.g. Revenue Reports, Customer Bookings History).

---

## Recommended Screenshots to Store

- `01_schema_creation.png`: Output of deploying tables and constraints.
- `02_data_insertion.png`: Logs confirming rows inserted and database committed.
- `03_customer_booking_history.png`: Query output grid showing customers and matching bookings.
- `04_package_revenue_report.png`: Sales dashboard showing projected vs collected revenue per tour package.
- `05_hotel_utilization_report.png`: Breakdown of hotel bookings and nights stay.
