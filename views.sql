-- =============================================================================
-- European Travel Organization Database System
-- Views DDL Script (views.sql)
-- Target Platform: Oracle Database 12c and later
-- Author: Senior Oracle SQL Database Architect & Data Engineer
-- =============================================================================

-- Clean up existing views to ensure a clean deployment
BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_customer_bookings';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_revenue_summary';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_package_details';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_payment_status';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW v_hotel_utilization';
EXCEPTION WHEN OTHERS THEN IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

-- -----------------------------------------------------------------------------
-- 1. View: v_customer_bookings
-- Purpose: Integrates customer info, package details, and booking metadata
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_customer_bookings AS
SELECT 
    b.booking_id,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email AS customer_email,
    p.package_id,
    p.package_name,
    b.booking_date,
    b.travel_date,
    b.number_of_travelers,
    p.price AS price_per_person,
    b.total_amount,
    b.booking_status
FROM BOOKINGS b
JOIN CUSTOMERS c ON b.customer_id = c.customer_id
JOIN TOUR_PACKAGES p ON b.package_id = p.package_id;

-- -----------------------------------------------------------------------------
-- 2. View: v_revenue_summary
-- Purpose: Package-wise financial performance analysis, summarizing bookings, 
--          revenue, collected funds, and pending outstanding amounts.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_revenue_summary AS
SELECT 
    p.package_id,
    p.package_name,
    p.price AS package_price,
    COUNT(CASE WHEN b.booking_status = 'Confirmed' THEN 1 END) AS confirmed_bookings_count,
    SUM(CASE WHEN b.booking_status = 'Confirmed' THEN b.number_of_travelers ELSE 0 END) AS total_travelers,
    SUM(CASE WHEN b.booking_status = 'Confirmed' THEN b.total_amount ELSE 0 END) AS projected_revenue,
    NVL(SUM(CASE WHEN b.booking_status = 'Confirmed' THEN 
        (SELECT SUM(pay.amount) FROM PAYMENTS pay 
         WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed') 
    ELSE 0 END), 0) AS revenue_collected,
    SUM(CASE WHEN b.booking_status = 'Confirmed' THEN b.total_amount ELSE 0 END) - 
    NVL(SUM(CASE WHEN b.booking_status = 'Confirmed' THEN 
        (SELECT SUM(pay.amount) FROM PAYMENTS pay 
         WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed') 
    ELSE 0 END), 0) AS outstanding_balance
FROM TOUR_PACKAGES p
LEFT JOIN BOOKINGS b ON p.package_id = b.package_id
GROUP BY p.package_id, p.package_name, p.price;

-- -----------------------------------------------------------------------------
-- 3. View: v_package_details
-- Purpose: Consolidated overview of packages, including destinations, hotel stays, and guide roles.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_package_details AS
SELECT 
    tp.package_id,
    tp.package_name,
    tp.duration_days,
    tp.price AS base_price,
    tp.start_date,
    tp.end_date,
    h.hotel_name,
    h.city AS hotel_city,
    h.stars AS hotel_stars,
    ph.nights AS nights_stayed,
    tg.first_name || ' ' || tg.last_name AS guide_name,
    pg.role AS guide_role
FROM TOUR_PACKAGES tp
LEFT JOIN PACKAGE_HOTELS ph ON tp.package_id = ph.package_id
LEFT JOIN HOTELS h ON ph.hotel_id = h.hotel_id
LEFT JOIN PACKAGE_GUIDES pg ON tp.package_id = pg.package_id
LEFT JOIN TOUR_GUIDES tg ON pg.guide_id = tg.guide_id;

-- -----------------------------------------------------------------------------
-- 4. View: v_payment_status
-- Purpose: Financial auditing view mapping the payment statuses and balances per customer booking.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_payment_status AS
SELECT 
    b.booking_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    p.package_name,
    b.total_amount AS booking_total,
    NVL((SELECT SUM(amount) FROM PAYMENTS WHERE booking_id = b.booking_id AND payment_status = 'Completed'), 0) AS amount_paid,
    b.total_amount - NVL((SELECT SUM(amount) FROM PAYMENTS WHERE booking_id = b.booking_id AND payment_status = 'Completed'), 0) AS amount_due,
    b.booking_status,
    CASE 
        WHEN b.booking_status = 'Cancelled' THEN 'Cancelled'
        WHEN NVL((SELECT SUM(amount) FROM PAYMENTS WHERE booking_id = b.booking_id AND payment_status = 'Completed'), 0) >= b.total_amount THEN 'Fully Paid'
        WHEN NVL((SELECT SUM(amount) FROM PAYMENTS WHERE booking_id = b.booking_id AND payment_status = 'Completed'), 0) > 0 THEN 'Partially Paid'
        ELSE 'Unpaid'
    END AS payment_health
FROM BOOKINGS b
JOIN CUSTOMERS c ON b.customer_id = c.customer_id
JOIN TOUR_PACKAGES p ON b.package_id = p.package_id;

-- -----------------------------------------------------------------------------
-- 5. View: v_hotel_utilization
-- Purpose: Evaluates hotel bookings and utilization metrics across the system
-- -----------------------------------------------------------------------------
CREATE OR REPLACE VIEW v_hotel_utilization AS
SELECT 
    h.hotel_id,
    h.hotel_name,
    h.stars,
    h.city,
    cnt.country_name,
    COUNT(ph.package_id) AS associated_packages_count,
    SUM(ph.nights) AS total_package_nights,
    NVL(SUM((SELECT SUM(b.number_of_travelers) FROM BOOKINGS b WHERE b.package_id = ph.package_id AND b.booking_status = 'Confirmed')), 0) AS total_guests_hosted
FROM HOTELS h
JOIN COUNTRIES cnt ON h.country_id = cnt.country_id
LEFT JOIN PACKAGE_HOTELS ph ON h.hotel_id = ph.hotel_id
GROUP BY h.hotel_id, h.hotel_name, h.stars, h.city, cnt.country_name;

COMMENT ON VIEW v_customer_bookings IS 'Summarized booking details including customer contact, dates, traveler numbers, and amount';
COMMENT ON VIEW v_revenue_summary IS 'Financial metrics tracking bookings count, travelers count, projected revenue, actual collection, and balances';
COMMENT ON VIEW v_package_details IS 'Shows packages linked with hotels, nights, assigned guides, and respective roles';
COMMENT ON VIEW v_payment_status IS 'Audit view comparing total booking price with collected amount and categorizing payment health';
COMMENT ON VIEW v_hotel_utilization IS 'Accommodations performance monitoring hotel listings, star ranks, associated packages, nights, and guests';
