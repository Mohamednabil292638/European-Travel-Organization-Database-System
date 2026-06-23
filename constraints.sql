-- =============================================================================
-- European Travel Organization Database System
-- Constraints & Index Optimization Script (constraints.sql)
-- Target Platform: Oracle Database 12c and later
-- Author: Senior Oracle SQL Database Architect & Data Engineer
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1. UNIQUE CONSTRAINTS
-- -----------------------------------------------------------------------------
ALTER TABLE COUNTRIES 
    ADD CONSTRAINT uq_country_name UNIQUE (country_name);

ALTER TABLE CUSTOMERS 
    ADD CONSTRAINT uq_customer_email UNIQUE (email);

ALTER TABLE TOUR_PACKAGES 
    ADD CONSTRAINT uq_package_name UNIQUE (package_name);

ALTER TABLE TOUR_GUIDES 
    ADD CONSTRAINT uq_guide_email UNIQUE (email);


-- -----------------------------------------------------------------------------
-- 2. CHECK CONSTRAINTS
-- -----------------------------------------------------------------------------
-- Country validation
ALTER TABLE COUNTRIES
    ADD CONSTRAINT chk_region CHECK (region IN ('Western Europe', 'Northern Europe', 'Southern Europe', 'Eastern Europe', 'Central Europe', 'Other'));

-- Customer validation (ensuring valid age/registration)
ALTER TABLE CUSTOMERS
    ADD CONSTRAINT chk_customer_email_format CHECK (email LIKE '%@%.%');

-- Tour Package validations
ALTER TABLE TOUR_PACKAGES
    ADD CONSTRAINT chk_package_price CHECK (price > 0);

ALTER TABLE TOUR_PACKAGES
    ADD CONSTRAINT chk_package_duration CHECK (duration_days > 0);

ALTER TABLE TOUR_PACKAGES
    ADD CONSTRAINT chk_package_dates CHECK (end_date >= start_date);

-- Hotel validations
ALTER TABLE HOTELS
    ADD CONSTRAINT chk_hotel_stars CHECK (stars BETWEEN 1 AND 5);

-- Tour Guide validations
ALTER TABLE TOUR_GUIDES
    ADD CONSTRAINT chk_guide_email_format CHECK (email LIKE '%@%.%');

-- Booking validations
ALTER TABLE BOOKINGS
    ADD CONSTRAINT chk_booking_travelers CHECK (number_of_travelers > 0);

ALTER TABLE BOOKINGS
    ADD CONSTRAINT chk_booking_amount CHECK (total_amount >= 0);

ALTER TABLE BOOKINGS
    ADD CONSTRAINT chk_booking_status CHECK (booking_status IN ('Pending', 'Confirmed', 'Cancelled'));

-- Payment validations
ALTER TABLE PAYMENTS
    ADD CONSTRAINT chk_payment_amount CHECK (amount > 0);

ALTER TABLE PAYMENTS
    ADD CONSTRAINT chk_payment_method CHECK (payment_method IN ('Credit Card', 'Bank Transfer', 'PayPal', 'Cash'));

ALTER TABLE PAYMENTS
    ADD CONSTRAINT chk_payment_status CHECK (payment_status IN ('Pending', 'Completed', 'Failed', 'Refunded'));

-- Package-Hotel validations
ALTER TABLE PACKAGE_HOTELS
    ADD CONSTRAINT chk_ph_nights CHECK (nights > 0);


-- -----------------------------------------------------------------------------
-- 3. REFERENTIAL INTEGRITY (FOREIGN KEYS)
-- -----------------------------------------------------------------------------
-- Customer -> Country
ALTER TABLE CUSTOMERS
    ADD CONSTRAINT fk_customers_countries FOREIGN KEY (country_id)
    REFERENCES COUNTRIES (country_id) ON DELETE SET NULL;

-- Hotel -> Country
ALTER TABLE HOTELS
    ADD CONSTRAINT fk_hotels_countries FOREIGN KEY (country_id)
    REFERENCES COUNTRIES (country_id) ON DELETE CASCADE;

-- Booking -> Customer
ALTER TABLE BOOKINGS
    ADD CONSTRAINT fk_bookings_customers FOREIGN KEY (customer_id)
    REFERENCES CUSTOMERS (customer_id) ON DELETE CASCADE;

-- Booking -> Package
ALTER TABLE BOOKINGS
    ADD CONSTRAINT fk_bookings_packages FOREIGN KEY (package_id)
    REFERENCES TOUR_PACKAGES (package_id) ON DELETE CASCADE;

-- Payment -> Booking
ALTER TABLE PAYMENTS
    ADD CONSTRAINT fk_payments_bookings FOREIGN KEY (booking_id)
    REFERENCES BOOKINGS (booking_id) ON DELETE CASCADE;

-- Package-Hotel Bridge
ALTER TABLE PACKAGE_HOTELS
    ADD CONSTRAINT fk_ph_packages FOREIGN KEY (package_id)
    REFERENCES TOUR_PACKAGES (package_id) ON DELETE CASCADE;

ALTER TABLE PACKAGE_HOTELS
    ADD CONSTRAINT fk_ph_hotels FOREIGN KEY (hotel_id)
    REFERENCES HOTELS (hotel_id) ON DELETE CASCADE;

-- Package-Guide Bridge
ALTER TABLE PACKAGE_GUIDES
    ADD CONSTRAINT fk_pg_packages FOREIGN KEY (package_id)
    REFERENCES TOUR_PACKAGES (package_id) ON DELETE CASCADE;

ALTER TABLE PACKAGE_GUIDES
    ADD CONSTRAINT fk_pg_guides FOREIGN KEY (guide_id)
    REFERENCES TOUR_GUIDES (guide_id) ON DELETE CASCADE;


-- -----------------------------------------------------------------------------
-- 4. PERFORMANCE OPTIMIZATION INDEXES
-- -----------------------------------------------------------------------------
-- Standard indexes on Foreign Keys to optimize queries, joins, and prevent table-level locks during updates
CREATE INDEX idx_customers_country ON CUSTOMERS(country_id);
CREATE INDEX idx_hotels_country ON HOTELS(country_id);
CREATE INDEX idx_bookings_customer ON BOOKINGS(customer_id);
CREATE INDEX idx_bookings_package ON BOOKINGS(package_id);
CREATE INDEX idx_payments_booking ON PAYMENTS(booking_id);
CREATE INDEX idx_ph_hotel ON PACKAGE_HOTELS(hotel_id);
CREATE INDEX idx_pg_guide ON PACKAGE_GUIDES(guide_id);

-- Composite Index for performance of booking reports
CREATE INDEX idx_bookings_date_status ON BOOKINGS(booking_date, booking_status);
