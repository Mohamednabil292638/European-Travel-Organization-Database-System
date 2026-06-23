-- =============================================================================
-- European Travel Organization Database System
-- Practical SQL Queries Script (queries.sql)
-- Target Platform: Oracle Database 12c and later
-- Author: Senior Oracle SQL Database Architect & Data Engineer
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Query 1: Customer Booking History
-- Lists all bookings along with customer name, package booked, travel date, and status.
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    b.booking_id,
    p.package_name,
    b.booking_date,
    b.travel_date,
    b.booking_status
FROM CUSTOMERS c
INNER JOIN BOOKINGS b ON c.customer_id = b.customer_id
INNER JOIN TOUR_PACKAGES p ON b.package_id = p.package_id
ORDER BY b.booking_date DESC;

-- -----------------------------------------------------------------------------
-- Query 2: Total System Revenue
-- Calculates total revenue generated from all Confirmed bookings.
-- -----------------------------------------------------------------------------
SELECT 
    SUM(total_amount) AS total_projected_revenue,
    COUNT(booking_id) AS total_confirmed_bookings
FROM BOOKINGS
WHERE booking_status = 'Confirmed';

-- -----------------------------------------------------------------------------
-- Query 3: Most Popular Tour Package
-- Identifies the package with the highest total number of travelers.
-- -----------------------------------------------------------------------------
SELECT 
    p.package_id,
    p.package_name,
    SUM(b.number_of_travelers) AS total_travelers
FROM TOUR_PACKAGES p
INNER JOIN BOOKINGS b ON p.package_id = b.package_id
WHERE b.booking_status = 'Confirmed'
GROUP BY p.package_id, p.package_name
ORDER BY total_travelers DESC;

-- -----------------------------------------------------------------------------
-- Query 4: Hotel Usage & Popularity Report
-- Reports how many tour packages and total nights each hotel is booked for.
-- -----------------------------------------------------------------------------
SELECT 
    h.hotel_id,
    h.hotel_name,
    h.city,
    COUNT(ph.package_id) AS package_association_count,
    SUM(ph.nights) AS total_nights_scheduled
FROM HOTELS h
LEFT JOIN PACKAGE_HOTELS ph ON h.hotel_id = ph.hotel_id
GROUP BY h.hotel_id, h.hotel_name, h.city
ORDER BY package_association_count DESC, total_nights_scheduled DESC;

-- -----------------------------------------------------------------------------
-- Query 5: Package Revenue Report
-- Summarizes projected revenue, actual payments collected, and unpaid balances per package.
-- -----------------------------------------------------------------------------
SELECT 
    p.package_name,
    SUM(b.total_amount) AS projected_revenue,
    SUM(NVL((SELECT SUM(amount) FROM PAYMENTS pay WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed'), 0)) AS revenue_collected,
    SUM(b.total_amount) - SUM(NVL((SELECT SUM(amount) FROM PAYMENTS pay WHERE pay.booking_id = b.booking_id AND pay.payment_status = 'Completed'), 0)) AS outstanding_balance
FROM TOUR_PACKAGES p
INNER JOIN BOOKINGS b ON p.package_id = b.package_id
WHERE b.booking_status = 'Confirmed'
GROUP BY p.package_name
ORDER BY projected_revenue DESC;

-- -----------------------------------------------------------------------------
-- Query 6: Customer Payment Status Report
-- Audit on payments made by customers against their booking amounts.
-- -----------------------------------------------------------------------------
SELECT 
    c.first_name || ' ' || c.last_name AS customer_name,
    b.booking_id,
    p.package_name,
    b.total_amount AS booking_total,
    NVL(SUM(pay.amount), 0) AS total_paid,
    b.total_amount - NVL(SUM(pay.amount), 0) AS balance_remaining
FROM CUSTOMERS c
INNER JOIN BOOKINGS b ON c.customer_id = b.customer_id
INNER JOIN TOUR_PACKAGES p ON b.package_id = p.package_id
LEFT JOIN PAYMENTS pay ON b.booking_id = pay.booking_id AND pay.payment_status = 'Completed'
GROUP BY c.first_name, c.last_name, b.booking_id, p.package_name, b.total_amount
ORDER BY balance_remaining DESC;

-- -----------------------------------------------------------------------------
-- Query 7: Guide Workload & Assignment Report
-- Tracks how many tour packages are assigned to each guide.
-- -----------------------------------------------------------------------------
SELECT 
    g.guide_id,
    g.first_name || ' ' || g.last_name AS guide_name,
    g.specialization,
    COUNT(pg.package_id) AS total_assigned_packages
FROM TOUR_GUIDES g
LEFT JOIN PACKAGE_GUIDES pg ON g.guide_id = pg.guide_id
GROUP BY g.guide_id, g.first_name, g.last_name, g.specialization
ORDER BY total_assigned_packages DESC;

-- -----------------------------------------------------------------------------
-- Query 8: Customers Registered in 2025
-- Filters customer profiles registered during the year 2025.
-- -----------------------------------------------------------------------------
SELECT 
    customer_id,
    first_name,
    last_name,
    email,
    registration_date
FROM CUSTOMERS
WHERE registration_date BETWEEN TO_DATE('2025-01-01', 'YYYY-MM-DD') AND TO_DATE('2025-12-31', 'YYYY-MM-DD')
ORDER BY registration_date ASC;

-- -----------------------------------------------------------------------------
-- Query 9: High-value Tour Packages
-- Lists packages with a price greater than 2000, ordered from highest to lowest.
-- -----------------------------------------------------------------------------
SELECT 
    package_name,
    price,
    duration_days
FROM TOUR_PACKAGES
WHERE price > 2000.00
ORDER BY price DESC;

-- -----------------------------------------------------------------------------
-- Query 10: Average Number of Travelers
-- Returns the average travel group size across all confirmed bookings.
-- -----------------------------------------------------------------------------
SELECT 
    ROUND(AVG(number_of_travelers), 2) AS avg_travelers_per_group
FROM BOOKINGS
WHERE booking_status = 'Confirmed';

-- -----------------------------------------------------------------------------
-- Query 11: Bookings Created in May 2025
-- Queries bookings placed during May 2025.
-- -----------------------------------------------------------------------------
SELECT 
    booking_id,
    customer_id,
    package_id,
    booking_date,
    total_amount
FROM BOOKINGS
WHERE booking_date >= TO_DATE('2025-05-01', 'YYYY-MM-DD') 
  AND booking_date <= TO_DATE('2025-05-31', 'YYYY-MM-DD')
ORDER BY booking_date;

-- -----------------------------------------------------------------------------
-- Query 12: Hotels in Southern Europe
-- Lists all hotels located in countries within the Southern Europe region.
-- -----------------------------------------------------------------------------
SELECT 
    h.hotel_name,
    h.city,
    c.country_name,
    c.region
FROM HOTELS h
INNER JOIN COUNTRIES c ON h.country_id = c.country_id
WHERE c.region = 'Southern Europe'
ORDER BY c.country_name, h.hotel_name;

-- -----------------------------------------------------------------------------
-- Query 13: Packages with Duration Above Average
-- Subquery: Finds packages that are longer than the average tour length.
-- -----------------------------------------------------------------------------
SELECT 
    package_name,
    duration_days,
    price
FROM TOUR_PACKAGES
WHERE duration_days > (SELECT AVG(duration_days) FROM TOUR_PACKAGES)
ORDER BY duration_days DESC;

-- -----------------------------------------------------------------------------
-- Query 14: Unassigned Tour Guides
-- Identifies guides who currently have no active assignments.
-- -----------------------------------------------------------------------------
SELECT 
    g.guide_id,
    g.first_name || ' ' || g.last_name AS guide_name,
    g.email,
    g.specialization
FROM TOUR_GUIDES g
LEFT JOIN PACKAGE_GUIDES pg ON g.guide_id = pg.guide_id
WHERE pg.package_id IS NULL;

-- -----------------------------------------------------------------------------
-- Query 15: Top 3 Highest Spending Customers
-- Subquery/Analytical query: Customers with highest accumulated confirmed bookings value.
-- -----------------------------------------------------------------------------
SELECT * FROM (
    SELECT 
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        SUM(b.total_amount) AS accumulated_spending
    FROM CUSTOMERS c
    INNER JOIN BOOKINGS b ON c.customer_id = b.customer_id
    WHERE b.booking_status = 'Confirmed'
    GROUP BY c.customer_id, c.first_name, c.last_name
    ORDER BY accumulated_spending DESC
) WHERE ROWNUM <= 3;

-- -----------------------------------------------------------------------------
-- Query 16: Packages featuring 5-Star Hotels
-- Correlated Subquery: Finds packages that stay in a 5-star hotel.
-- -----------------------------------------------------------------------------
SELECT 
    tp.package_id,
    tp.package_name,
    tp.price
FROM TOUR_PACKAGES tp
WHERE EXISTS (
    SELECT 1 
    FROM PACKAGE_HOTELS ph
    INNER JOIN HOTELS h ON ph.hotel_id = h.hotel_id
    WHERE ph.package_id = tp.package_id AND h.stars = 5
);

-- -----------------------------------------------------------------------------
-- Query 17: Package Booking & Cancellation Metrics
-- Computes the bookings volume and cancellation ratios per package.
-- -----------------------------------------------------------------------------
SELECT 
    p.package_name,
    COUNT(b.booking_id) AS total_bookings,
    SUM(CASE WHEN b.booking_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_bookings,
    ROUND((SUM(CASE WHEN b.booking_status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(b.booking_id)) * 100, 2) AS cancellation_rate_pct
FROM TOUR_PACKAGES p
LEFT JOIN BOOKINGS b ON p.package_id = b.package_id
GROUP BY p.package_name
ORDER BY total_bookings DESC;

-- -----------------------------------------------------------------------------
-- Query 18: Packages with Multiple Guides
-- HAVING: Filters packages assigned to more than 1 guide.
-- -----------------------------------------------------------------------------
SELECT 
    p.package_name,
    COUNT(pg.guide_id) AS guide_count
FROM TOUR_PACKAGES p
INNER JOIN PACKAGE_GUIDES pg ON p.package_id = pg.package_id
GROUP BY p.package_name
HAVING COUNT(pg.guide_id) > 1;

-- -----------------------------------------------------------------------------
-- Query 19: Long Hotel Stays Report
-- HAVING: Lists hotels where packages stay for more than 5 nights.
-- -----------------------------------------------------------------------------
SELECT 
    h.hotel_name,
    h.city,
    SUM(ph.nights) AS total_nights_allocated
FROM HOTELS h
INNER JOIN PACKAGE_HOTELS ph ON h.hotel_id = ph.hotel_id
GROUP BY h.hotel_name, h.city
HAVING SUM(ph.nights) > 5;

-- -----------------------------------------------------------------------------
-- Query 20: Audit of Non-Successful Payments
-- Lists details of all failed or refunded payment transactions.
-- -----------------------------------------------------------------------------
SELECT 
    p.payment_id,
    p.booking_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    p.amount,
    p.payment_method,
    p.payment_status,
    p.payment_date
FROM PAYMENTS p
INNER JOIN BOOKINGS b ON p.booking_id = b.booking_id
INNER JOIN CUSTOMERS c ON b.customer_id = c.customer_id
WHERE p.payment_status IN ('Failed', 'Refunded')
ORDER BY p.payment_date DESC;

-- -----------------------------------------------------------------------------
-- Query 21: Customers Who Booked Multiple Tours
-- Groups bookings to identify customers with more than 1 reservation.
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(b.booking_id) AS total_bookings_made
FROM CUSTOMERS c
INNER JOIN BOOKINGS b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(b.booking_id) > 1
ORDER BY total_bookings_made DESC;

-- -----------------------------------------------------------------------------
-- Query 22: Revenue Trend by Payment Method
-- Displays sum and average of payments grouped by payment method.
-- -----------------------------------------------------------------------------
SELECT 
    payment_method,
    COUNT(payment_id) AS transactions_count,
    SUM(amount) AS total_processed,
    ROUND(AVG(amount), 2) AS avg_transaction_amount
FROM PAYMENTS
WHERE payment_status = 'Completed'
GROUP BY payment_method
ORDER BY total_processed DESC;

-- -----------------------------------------------------------------------------
-- Query 23: Youngest and Oldest Customers
-- Aggregates customer birth dates to find extreme values.
-- -----------------------------------------------------------------------------
SELECT 
    MIN(birth_date) AS oldest_customer_birthdate,
    MAX(birth_date) AS youngest_customer_birthdate
FROM CUSTOMERS;

-- -----------------------------------------------------------------------------
-- Query 24: Customers Without Bookings
-- Outer Join: Identifies registered customers who haven't booked a trip yet.
-- -----------------------------------------------------------------------------
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    c.registration_date
FROM CUSTOMERS c
LEFT JOIN BOOKINGS b ON c.customer_id = b.customer_id
WHERE b.booking_id IS NULL
ORDER BY c.registration_date ASC;

-- -----------------------------------------------------------------------------
-- Query 25: Experienced Guides in Lead Roles
-- Filters guides hired before 2021 acting as 'Lead Guide'.
-- -----------------------------------------------------------------------------
SELECT 
    g.first_name || ' ' || g.last_name AS guide_name,
    g.hire_date,
    p.package_name,
    pg.role
FROM TOUR_GUIDES g
INNER JOIN PACKAGE_GUIDES pg ON g.guide_id = pg.guide_id
INNER JOIN TOUR_PACKAGES p ON pg.package_id = p.package_id
WHERE g.hire_date < TO_DATE('2021-01-01', 'YYYY-MM-DD')
  AND pg.role = 'Lead Guide'
ORDER BY g.hire_date;

-- -----------------------------------------------------------------------------
-- Query 26: Large Group Bookings Report
-- Subquery: Lists bookings where traveler size exceeds system-wide average.
-- -----------------------------------------------------------------------------
SELECT 
    b.booking_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    p.package_name,
    b.number_of_travelers
FROM BOOKINGS b
INNER JOIN CUSTOMERS c ON b.customer_id = c.customer_id
INNER JOIN TOUR_PACKAGES p ON b.package_id = p.package_id
WHERE b.number_of_travelers > (SELECT AVG(number_of_travelers) FROM BOOKINGS)
ORDER BY b.number_of_travelers DESC;
