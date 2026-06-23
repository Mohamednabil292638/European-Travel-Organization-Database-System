# European Travel Organization Database System - Technical Documentation

This document provides a comprehensive technical overview of the relational database architecture designed for the **European Travel Organization**.

---

## 1. Project Overview & Objectives

The European Travel Organization is a specialized tour operator that designs, coordinates, and books multi-destination European holiday packages. To manage their growing operations, this relational database system was designed from the ground up to support high-integrity transactions, complex data relationships, and analytical business reporting.

### Objectives
- **Centralize Operational Data**: Consolidate countries, customers, accommodations, packages, guides, bookings, and payments into a single source of truth.
- **Enforce Referential Integrity**: Maintain strict business rules (e.g., ensuring payments are only made for valid bookings, packages always map to valid hotels, and guides are qualified).
- **Facilitate Business Intelligence**: Support reporting on revenue, guide workloads, hotel utilization, and customer buying patterns.
- **Ensure Performance and Scalability**: Implement optimal indices on foreign keys and compound indices on frequently queried search criteria.

---

## 2. Relational Database Design & Normalization

The database conforms to the **Third Normal Form (3NF)**. All tables contain atomic values, transitively dependent attributes are separated, and all fields relate directly to the primary key.

### Table Catalog & Schema Mapping

The database consists of 9 core tables:

| Table Name | Primary Key | Foreign Keys | Purpose |
| :--- | :--- | :--- | :--- |
| **`COUNTRIES`** | `country_id` | *None* | Stores European destinations and customer nationality data. |
| **`CUSTOMERS`** | `customer_id` | `country_id` | Customer profile, email, phone, and registration record. |
| **`TOUR_PACKAGES`** | `package_id` | *None* | Catalog of curated tour plans, start/end dates, and base prices. |
| **`HOTELS`** | `hotel_id` | `country_id` | Accommodation options with quality star ratings and locations. |
| **`TOUR_GUIDES`** | `guide_id` | *None* | Details on tour guides, hire history, and specializations. |
| **`BOOKINGS`** | `booking_id` | `customer_id`, `package_id` | Reservation details linking customers to tour packages. |
| **`PAYMENTS`** | `payment_id` | `booking_id` | Ledger entries documenting customer payments, status, and method. |
| **`PACKAGE_HOTELS`** | `(package_id, hotel_id)` | `package_id`, `hotel_id` | Bridge resolving many-to-many relationship: hotels in a package. |
| **`PACKAGE_GUIDES`** | `(package_id, guide_id)` | `package_id`, `guide_id` | Bridge resolving many-to-many relationship: guides assigned to a package. |

---

## 3. Detailed Table Specifications

### COUNTRIES Table
- `country_id`: `NUMBER` (Auto-generated PK)
- `country_name`: `VARCHAR2(100)` (Unique, Not Null) - e.g., 'France'
- `region`: `VARCHAR2(50)` (Not Null, Checked) - e.g., 'Western Europe'

### CUSTOMERS Table
- `customer_id`: `NUMBER` (Auto-generated PK)
- `first_name`: `VARCHAR2(50)` (Not Null)
- `last_name`: `VARCHAR2(50)` (Not Null)
- `email`: `VARCHAR2(100)` (Unique, Checked format, Not Null)
- `phone`: `VARCHAR2(20)` (Optional)
- `birth_date`: `DATE` (Optional)
- `country_id`: `NUMBER` (FK referencing `COUNTRIES.country_id`, Nullable)
- `registration_date`: `DATE` (Default `SYSDATE`, Not Null)

### TOUR_PACKAGES Table
- `package_id`: `NUMBER` (Auto-generated PK)
- `package_name`: `VARCHAR2(100)` (Unique, Not Null)
- `description`: `VARCHAR2(1000)` (Optional)
- `price`: `NUMBER(10,2)` (Checked > 0, Not Null)
- `duration_days`: `NUMBER(3)` (Checked > 0, Not Null)
- `start_date`: `DATE` (Not Null)
- `end_date`: `DATE` (Not Null, Checked end_date >= start_date)

### HOTELS Table
- `hotel_id`: `NUMBER` (Auto-generated PK)
- `hotel_name`: `VARCHAR2(100)` (Not Null)
- `stars`: `NUMBER(1)` (Checked between 1 and 5, Not Null)
- `address`: `VARCHAR2(200)` (Optional)
- `city`: `VARCHAR2(100)` (Not Null)
- `country_id`: `NUMBER` (FK referencing `COUNTRIES.country_id`, Not Null)

### TOUR_GUIDES Table
- `guide_id`: `NUMBER` (Auto-generated PK)
- `first_name`: `VARCHAR2(50)` (Not Null)
- `last_name`: `VARCHAR2(50)` (Not Null)
- `email`: `VARCHAR2(100)` (Unique, Checked format, Not Null)
- `phone`: `VARCHAR2(20)` (Optional)
- `hire_date`: `DATE` (Default `SYSDATE`, Not Null)
- `specialization`: `VARCHAR2(100)` (Optional)

### BOOKINGS Table
- `booking_id`: `NUMBER` (Auto-generated PK)
- `customer_id`: `NUMBER` (FK referencing `CUSTOMERS.customer_id`, Not Null)
- `package_id`: `NUMBER` (FK referencing `TOUR_PACKAGES.package_id`, Not Null)
- `booking_date`: `DATE` (Default `SYSDATE`, Not Null)
- `travel_date`: `DATE` (Not Null)
- `number_of_travelers`: `NUMBER(3)` (Default 1, Checked > 0, Not Null)
- `total_amount`: `NUMBER(10,2)` (Checked >= 0, Not Null)
- `booking_status`: `VARCHAR2(20)` (Default 'Pending', Checked IN ('Pending', 'Confirmed', 'Cancelled'), Not Null)

### PAYMENTS Table
- `payment_id`: `NUMBER` (Auto-generated PK)
- `booking_id`: `NUMBER` (FK referencing `BOOKINGS.booking_id`, Not Null)
- `payment_date`: `DATE` (Default `SYSDATE`, Not Null)
- `amount`: `NUMBER(10,2)` (Checked > 0, Not Null)
- `payment_method`: `VARCHAR2(30)` (Checked IN ('Credit Card', 'Bank Transfer', 'PayPal', 'Cash'), Not Null)
- `payment_status`: `VARCHAR2(20)` (Default 'Pending', Checked IN ('Pending', 'Completed', 'Failed', 'Refunded'), Not Null)

### PACKAGE_HOTELS (Many-to-Many Bridge)
- `package_id`: `NUMBER` (Composite PK, FK referencing `TOUR_PACKAGES.package_id`)
- `hotel_id`: `NUMBER` (Composite PK, FK referencing `HOTELS.hotel_id`)
- `nights`: `NUMBER(3)` (Checked > 0, Not Null)

### PACKAGE_GUIDES (Many-to-Many Bridge)
- `package_id`: `NUMBER` (Composite PK, FK referencing `TOUR_PACKAGES.package_id`)
- `guide_id`: `NUMBER` (Composite PK, FK referencing `TOUR_GUIDES.guide_id`)
- `role`: `VARCHAR2(50)` (Not Null, e.g., 'Lead Guide', 'Assistant Guide')

---

## 4. Relationship Explanations

### One-to-Many (1:N) Relationships
1. **`COUNTRIES` to `CUSTOMERS`**: A customer belongs to one origin country, but a country can have many registered customers.
2. **`COUNTRIES` to `HOTELS`**: A hotel must reside in a single country, but a country can contain multiple contracted hotels.
3. **`CUSTOMERS` to `BOOKINGS`**: A customer can make multiple travel package bookings over time.
4. **`TOUR_PACKAGES` to `BOOKINGS`**: A tour package can have multiple bookings from different customer accounts.
5. **`BOOKINGS` to `PAYMENTS`**: A booking can have multiple payment records associated with it (allowing multi-stage deposits or incremental payments).

### Many-to-Many (M:N) Relationships
1. **`TOUR_PACKAGES` and `HOTELS` (via `PACKAGE_HOTELS`)**: A tour package stops at multiple hotels during its itinerary. Concurrently, a hotel can host guests across different packages.
2. **`TOUR_PACKAGES` and `TOUR_GUIDES` (via `PACKAGE_GUIDES`)**: A package can be run by multiple guides (e.g., a lead guide and a local history expert). Conversely, a tour guide can be scheduled across multiple packages throughout the year.

---

## 5. SQL Database Features Used

- **Auto-Generating Identity Columns**: Modern Oracle DDL syntax (`GENERATED ALWAYS AS IDENTITY`) handles unique identifier assignment efficiently.
- **Declarative Integrity Constraints**: Standardized validation using `CHECK`, `UNIQUE`, `NOT NULL`, and `FOREIGN KEY` definitions prevents garbage data entries.
- **Performance Indexing**: Standard B-Tree indices on foreign keys are implemented to speed up JOIN operations and prevent lock escalation on parent-child updates.
- **Reporting Database Views**: Complex SQL joins are encapsulated in easy-to-read database views (`v_customer_bookings`, `v_revenue_summary`, etc.) protecting base tables from direct queries.
- **Data Conversion**: Oracle-specific format translation (`TO_DATE`) ensures seamless date queries independent of client configurations.
- **Aggregate functions and Subqueries**: Detailed query optimization combining GROUP BY, HAVING, and correlated subqueries to analyze complex business logics.

---

## 6. Learning Outcomes

1. **Relational Schema Design**: Mastered modeling complex many-to-many relationship structures using explicit mapping bridge tables to hold transaction attributes (like `nights` or `role`).
2. **Oracle Syntax Fluency**: Developed native Oracle DDL scripts using `GENERATED AS IDENTITY`, sequence control, specific string/number size optimizations, and custom triggers.
3. **Data Integrity Assurance**: Implemented strict validation checks at the DB layer, reducing reliance on application-level filtering.
4. **Analytical SQL Proficiency**: Formulated complex queries utilizing advanced joins, aggregation, nesting, and subqueries to solve real-world tourism business issues.
