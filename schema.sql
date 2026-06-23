-- =============================================================================
-- European Travel Organization Database System
-- Schema DDL Script (schema.sql)
-- Target Platform: Oracle Database 12c and later
-- Author: Senior Oracle SQL Database Architect & Data Engineer
-- =============================================================================

-- Clean up existing tables to ensure a clean deployment (ordered to respect dependencies)
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PACKAGE_GUIDES CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PACKAGE_HOTELS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE PAYMENTS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE BOOKINGS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE TOUR_GUIDES CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE HOTELS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE TOUR_PACKAGES CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE CUSTOMERS CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE COUNTRIES CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-- -----------------------------------------------------------------------------
-- 1. COUNTRIES Table
-- -----------------------------------------------------------------------------
CREATE TABLE COUNTRIES (
    country_id   NUMBER GENERATED ALWAYS AS IDENTITY,
    country_name VARCHAR2(100) NOT NULL,
    region       VARCHAR2(50) NOT NULL,
    CONSTRAINT pk_countries PRIMARY KEY (country_id)
);

-- -----------------------------------------------------------------------------
-- 2. CUSTOMERS Table
-- -----------------------------------------------------------------------------
CREATE TABLE CUSTOMERS (
    customer_id       NUMBER GENERATED ALWAYS AS IDENTITY,
    first_name        VARCHAR2(50) NOT NULL,
    last_name         VARCHAR2(50) NOT NULL,
    email             VARCHAR2(100) NOT NULL,
    phone             VARCHAR2(20),
    birth_date        DATE,
    country_id        NUMBER,
    registration_date DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id)
);

-- -----------------------------------------------------------------------------
-- 3. TOUR_PACKAGES Table
-- -----------------------------------------------------------------------------
CREATE TABLE TOUR_PACKAGES (
    package_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    package_name   VARCHAR2(100) NOT NULL,
    description    VARCHAR2(1000),
    price          NUMBER(10, 2) NOT NULL,
    duration_days  NUMBER(3) NOT NULL,
    start_date     DATE NOT NULL,
    end_date       DATE NOT NULL,
    CONSTRAINT pk_tour_packages PRIMARY KEY (package_id)
);

-- -----------------------------------------------------------------------------
-- 4. HOTELS Table
-- -----------------------------------------------------------------------------
CREATE TABLE HOTELS (
    hotel_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    hotel_name   VARCHAR2(100) NOT NULL,
    stars        NUMBER(1) NOT NULL,
    address      VARCHAR2(200),
    city         VARCHAR2(100) NOT NULL,
    country_id   NUMBER NOT NULL,
    CONSTRAINT pk_hotels PRIMARY KEY (hotel_id)
);

-- -----------------------------------------------------------------------------
-- 5. TOUR_GUIDES Table
-- -----------------------------------------------------------------------------
CREATE TABLE TOUR_GUIDES (
    guide_id       NUMBER GENERATED ALWAYS AS IDENTITY,
    first_name     VARCHAR2(50) NOT NULL,
    last_name      VARCHAR2(50) NOT NULL,
    email          VARCHAR2(100) NOT NULL,
    phone          VARCHAR2(20),
    hire_date      DATE DEFAULT SYSDATE NOT NULL,
    specialization VARCHAR2(100),
    CONSTRAINT pk_tour_guides PRIMARY KEY (guide_id)
);

-- -----------------------------------------------------------------------------
-- 6. BOOKINGS Table
-- -----------------------------------------------------------------------------
CREATE TABLE BOOKINGS (
    booking_id          NUMBER GENERATED ALWAYS AS IDENTITY,
    customer_id         NUMBER NOT NULL,
    package_id          NUMBER NOT NULL,
    booking_date        DATE DEFAULT SYSDATE NOT NULL,
    travel_date         DATE NOT NULL,
    number_of_travelers NUMBER(3) DEFAULT 1 NOT NULL,
    total_amount        NUMBER(10, 2) NOT NULL,
    booking_status      VARCHAR2(20) DEFAULT 'Pending' NOT NULL,
    CONSTRAINT pk_bookings PRIMARY KEY (booking_id)
);

-- -----------------------------------------------------------------------------
-- 7. PAYMENTS Table
-- -----------------------------------------------------------------------------
CREATE TABLE PAYMENTS (
    payment_id     NUMBER GENERATED ALWAYS AS IDENTITY,
    booking_id     NUMBER NOT NULL,
    payment_date   DATE DEFAULT SYSDATE NOT NULL,
    amount         NUMBER(10, 2) NOT NULL,
    payment_method VARCHAR2(30) NOT NULL,
    payment_status VARCHAR2(20) DEFAULT 'Pending' NOT NULL,
    CONSTRAINT pk_payments PRIMARY KEY (payment_id)
);

-- -----------------------------------------------------------------------------
-- 8. PACKAGE_HOTELS Table (Many-to-Many Bridge)
-- -----------------------------------------------------------------------------
CREATE TABLE PACKAGE_HOTELS (
    package_id NUMBER NOT NULL,
    hotel_id   NUMBER NOT NULL,
    nights     NUMBER(3) NOT NULL,
    CONSTRAINT pk_package_hotels PRIMARY KEY (package_id, hotel_id)
);

-- -----------------------------------------------------------------------------
-- 9. PACKAGE_GUIDES Table (Many-to-Many Bridge)
-- -----------------------------------------------------------------------------
CREATE TABLE PACKAGE_GUIDES (
    package_id NUMBER NOT NULL,
    guide_id   NUMBER NOT NULL,
    role       VARCHAR2(50) NOT NULL,
    CONSTRAINT pk_package_guides PRIMARY KEY (package_id, guide_id)
);

COMMENT ON TABLE COUNTRIES IS 'Stores metadata for European and customer origin countries';
COMMENT ON TABLE CUSTOMERS IS 'Stores detailed tourist profiles registered with the organization';
COMMENT ON TABLE TOUR_PACKAGES IS 'Catalog of seasonal holiday tour packages';
COMMENT ON TABLE HOTELS IS 'Accommodations contracted across destinations';
COMMENT ON TABLE TOUR_GUIDES IS 'Professional guides managing customer excursions';
COMMENT ON TABLE BOOKINGS IS 'Records connecting customers to package reservations';
COMMENT ON TABLE PAYMENTS IS 'Financial transactions tied to customer bookings';
COMMENT ON TABLE PACKAGE_HOTELS IS 'Cross-reference resolving hotel stays per tour package';
COMMENT ON TABLE PACKAGE_GUIDES IS 'Cross-reference mapping guides assigned to tour packages';
