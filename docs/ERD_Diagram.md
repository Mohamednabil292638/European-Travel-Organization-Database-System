# Entity-Relationship Diagram (ERD)

This document provides a visual mapping of the **European Travel Organization Database System** schema using Mermaid.

## Mermaid Entity-Relationship Model

```mermaid
erDiagram
    COUNTRIES {
        number country_id PK
        varchar country_name
        varchar region
    }

    CUSTOMERS {
        number customer_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar phone
        date birth_date
        number country_id FK
        date registration_date
    }

    TOUR_PACKAGES {
        number package_id PK
        varchar package_name
        varchar description
        number price
        number duration_days
        date start_date
        date end_date
    }

    HOTELS {
        number hotel_id PK
        varchar hotel_name
        number stars
        varchar address
        varchar city
        number country_id FK
    }

    TOUR_GUIDES {
        number guide_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar phone
        date hire_date
        varchar specialization
    }

    BOOKINGS {
        number booking_id PK
        number customer_id FK
        number package_id FK
        date booking_date
        date travel_date
        number number_of_travelers
        number total_amount
        varchar booking_status
    }

    PAYMENTS {
        number payment_id PK
        number booking_id FK
        date payment_date
        number amount
        varchar payment_method
        varchar payment_status
    }

    PACKAGE_HOTELS {
        number package_id PK, FK
        number hotel_id PK, FK
        number nights
    }

    PACKAGE_GUIDES {
        number package_id PK, FK
        number guide_id PK, FK
        varchar role
    }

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

## Structural Design Summary

1. **Entities and Attributes**: Every table has a clearly defined primary key using auto-generated `NUMBER` identifiers. Columns have exact types and nullability constraints.
2. **Cardinalities**:
   - **One-to-Many (`||--o{`)**: Models parent-child dependencies. e.g., one country has zero, one, or many customers.
   - **Many-to-Many Bridge (`||--|{` and `}|--||`)**: Employs associative tables (`PACKAGE_HOTELS` and `PACKAGE_GUIDES`) to map complex relationships without database redundancy.
