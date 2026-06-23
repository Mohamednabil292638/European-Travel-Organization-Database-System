# European Travel Organization Database System

[![Database](https://img.shields.io/badge/Database-Oracle%20SQL-red?style=flat-square&logo=oracle)](https://www.oracle.com/database/)
[![Normalization](https://img.shields.io/badge/Normalization-3NF-blue?style=flat-square)](#database-design)
[![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)](#)

A production-ready Oracle SQL relational database system designed to manage and optimize operations for a **European Travel Organization**. This database coordinates packages, destination countries, hotels, customers, tour guides, bookings, and payment transactions under strict referential integrity rules and 3NF normalization.

---

## 🗺️ Project Overview

The **European Travel Organization Database System** is a relational database designed to support tour agency workflows. It tracks holiday packages across Europe, aligns customers to bookings, ledger records for payment transactions, and guides to their assigned tour packages. It serves as both an operational transaction ledger and an analytical database for performance reporting.

---

## ✨ Features

- **3NF Normalization**: Complete structural optimization eliminating data redundancies.
- **Strict Referential Integrity**: Cascading actions on deletes, custom domain validations using `CHECK` constraints, and email format rules.
- **Bridge Tables with Attributes**: Resolves many-to-many relationships (e.g., packages and hotels) and stores transaction details directly in the bridge (like guide roles and hotel stay duration).
- **High-Utility Views**: Enriched business reports tracking monthly revenues, booking health, and hotel utilization statistics.
- **Index Optimization**: Enhanced indices on foreign keys to optimize joins and prevent table lock escalations.
- **26 Production-Quality Queries**: Pre-written business queries ranging from standard joins to complex aggregation, subqueries, and analytical patterns.

---

## 🛠️ Technology Stack

- **Platform**: Oracle Database (12c, 18c, 19c, 21c, 23c Compatible)
- **Language**: Oracle SQL / DDL / DQL
- **Design Tools**: Mermaid Live Editor for Entity-Relationship Diagrams (ERD)

---

## 🗂️ Database Design & Tables Used

The database is built on **9 normalized tables**:

1. **`COUNTRIES`**: Destination details and tourist origin metadata.
2. **`CUSTOMERS`**: Customer profiles containing registration timestamps and nationality links.
3. **`TOUR_PACKAGES`**: Details of trips, prices, duration, and dates.
4. **`HOTELS`**: Contracted hotels categorized by stars.
5. **`TOUR_GUIDES`**: Professional staff assigned to packages.
6. **`BOOKINGS`**: Transaction records linking customers to tour packages.
7. **`PAYMENTS`**: Booking payment details (Credit Card, PayPal, Bank Transfer).
8. **`PACKAGE_HOTELS`**: Bridge linking packages to multiple overnight hotels.
9. **`PACKAGE_GUIDES`**: Bridge associating multiple guides to tour packages.

---

## 📊 Entity Relationship Diagram (ERD)

A visual representation of the schema and table connections. Details can be viewed in the [ERD Diagram Doc](file:///d:/European-Travel-Organization-Database-System/docs/ERD_Diagram.md).

```mermaid
erDiagram
    COUNTRIES ||--o{ CUSTOMERS : "origin for"
    COUNTRIES ||--o{ HOTELS : "located in"
    CUSTOMERS ||--o{ BOOKINGS : "makes"
    TOUR_PACKAGES ||--o{ BOOKINGS : "sold in"
    BOOKINGS ||--o{ PAYMENTS : "paid through"
    TOUR_PACKAGES ||--|{ PACKAGE_HOTELS : "utilizes"
    HOTELS ||--|{ PACKAGE_HOTELS : "reserved by"
    TOUR_PACKAGES ||--|{ PACKAGE_GUIDES : "scheduled with"
    TOUR_GUIDES ||--|{ PACKAGE_GUIDES : "serves"
```

---

## 📁 Project Structure

```text
European-Travel-Organization-Database-System/
├── README.md                  # Main GitHub documentation
├── schema.sql                 # Base tables and primary keys DDL
├── constraints.sql            # FKs, CHECKs, UNIQUE constraints, and indexes DDL
├── insert_data.sql            # Sample data insertion script (DML)
├── views.sql                  # Business reporting views
├── queries.sql                # 26 operational & analytical business queries
├── database_documentation.md  # Detailed system architecture document
├── docs/
│   └── ERD_Diagram.md         # Full Mermaid-based ER Diagram
└── screenshots/
    └── README.md              # Instructions for saving verification screenshots
```

---

## ⚙️ Installation & Deployment Order

Deploy scripts sequentially in your Oracle SQL Workspace (SQL*Plus, SQL Developer, or Live SQL):

1. **Create Tables**: Execute [schema.sql](file:///d:/European-Travel-Organization-Database-System/schema.sql)
2. **Apply Constraints**: Execute [constraints.sql](file:///d:/European-Travel-Organization-Database-System/constraints.sql)
3. **Load Sample Data**: Execute [insert_data.sql](file:///d:/European-Travel-Organization-Database-System/insert_data.sql)
4. **Compile Views**: Execute [views.sql](file:///d:/European-Travel-Organization-Database-System/views.sql)
5. **Run Queries**: Execute [queries.sql](file:///d:/European-Travel-Organization-Database-System/queries.sql)

---

## 📝 Sample Queries

Here are previews of the business queries available in [queries.sql](file:///d:/European-Travel-Organization-Database-System/queries.sql):

### 1. Package Revenue & Financial Balance
```sql
SELECT 
    p.package_name,
    SUM(b.total_amount) AS projected_revenue,
    SUM(NVL((SELECT SUM(amount) FROM PAYMENTS pay WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed'), 0)) AS revenue_collected,
    SUM(b.total_amount) - SUM(NVL((SELECT SUM(amount) FROM PAYMENTS pay WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed'), 0)) AS outstanding_balance
FROM TOUR_PACKAGES p
INNER JOIN BOOKINGS b ON p.package_id = b.package_id
WHERE b.booking_status = 'Confirmed'
GROUP BY p.package_name;
```

### 2. High-Capacity Travel Groups
```sql
SELECT b.booking_id, c.last_name, p.package_name, b.number_of_travelers
FROM BOOKINGS b
INNER JOIN CUSTOMERS c ON b.customer_id = c.customer_id
INNER JOIN TOUR_PACKAGES p ON b.package_id = p.package_id
WHERE b.number_of_travelers > (SELECT AVG(number_of_travelers) FROM BOOKINGS);
```

---

## 🎓 Learning Outcomes

- Formulated structural associations using bridge tables for M:N relations.
- Gained experience using Oracle SQL identity sequences and constraints.
- Developed optimization methods including standard indexes on Foreign Keys.
- Built abstract views facilitating simple data access for reporting systems.

---

## 🚀 Future Enhancements

- **PL/SQL Triggers**: Automate currency conversion and booking capacity checks.
- **Stored Procedures**: Implement transactional packages for placing bookings and processing refunds.
- **Reporting Dashboard**: Hook up BI tools (Tableau, PowerBI) to database views for real-time sales reporting.
