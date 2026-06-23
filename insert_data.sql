-- =============================================================================
-- European Travel Organization Database System
-- Data Insertion Script (insert_data.sql)
-- Target Platform: Oracle Database 12c and later
-- Author: Senior Oracle SQL Database Architect & Data Engineer
-- =============================================================================

-- Ensure clean transactional state
COMMIT;

-- -----------------------------------------------------------------------------
-- 1. Populate COUNTRIES (10 Countries)
-- -----------------------------------------------------------------------------
INSERT INTO COUNTRIES (country_name, region) VALUES ('Italy', 'Southern Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('France', 'Western Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Spain', 'Southern Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Germany', 'Central Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Greece', 'Southern Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Austria', 'Central Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Switzerland', 'Central Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Netherlands', 'Western Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('Portugal', 'Southern Europe');
INSERT INTO COUNTRIES (country_name, region) VALUES ('United Kingdom', 'Northern Europe');

-- -----------------------------------------------------------------------------
-- 2. Populate CUSTOMERS (20 Customers)
-- -----------------------------------------------------------------------------
INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('John', 'Doe', 'john.doe@email.com', '+1-555-0101', TO_DATE('1985-05-12', 'YYYY-MM-DD'), 10, TO_DATE('2025-01-15', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Jane', 'Smith', 'jane.smith@email.com', '+1-555-0102', TO_DATE('1990-09-23', 'YYYY-MM-DD'), 10, TO_DATE('2025-01-20', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Alessandro', 'Rossi', 'alessandro.rossi@email.it', '+39-333-12345', TO_DATE('1978-02-11', 'YYYY-MM-DD'), 1, TO_DATE('2025-02-01', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Marie', 'Dubois', 'marie.dubois@email.fr', '+33-6-123456', TO_DATE('1993-07-04', 'YYYY-MM-DD'), 2, TO_DATE('2025-02-05', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Carlos', 'Garcia', 'carlos.garcia@email.es', '+34-600-123456', TO_DATE('1988-11-30', 'YYYY-MM-DD'), 3, TO_DATE('2025-02-10', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Michael', 'Schmidt', 'michael.schmidt@email.de', '+49-170-123456', TO_DATE('1982-04-15', 'YYYY-MM-DD'), 4, TO_DATE('2025-02-15', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Eleni', 'Papadopoulou', 'eleni.papa@email.gr', '+30-697-123456', TO_DATE('1995-12-05', 'YYYY-MM-DD'), 5, TO_DATE('2025-03-01', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Hans', 'Huber', 'hans.huber@email.at', '+43-664-123456', TO_DATE('1970-08-20', 'YYYY-MM-DD'), 6, TO_DATE('2025-03-05', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Sarah', 'Meier', 'sarah.meier@email.ch', '+41-79-1234567', TO_DATE('1989-01-25', 'YYYY-MM-DD'), 7, TO_DATE('2025-03-10', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Jan', 'de Jong', 'jan.dejong@email.nl', '+31-6-12345678', TO_DATE('1981-10-14', 'YYYY-MM-DD'), 8, TO_DATE('2025-03-12', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Ana', 'Silva', 'ana.silva@email.pt', '+351-912-345678', TO_DATE('1992-06-18', 'YYYY-MM-DD'), 9, TO_DATE('2025-03-15', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('David', 'Brown', 'david.brown@email.uk', '+44-7700-900077', TO_DATE('1984-03-09', 'YYYY-MM-DD'), 10, TO_DATE('2025-03-20', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Emma', 'Wilson', 'emma.wilson@email.com', '+1-555-0103', TO_DATE('1991-05-24', 'YYYY-MM-DD'), 10, TO_DATE('2025-03-22', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Sofia', 'Bianchi', 'sofia.bianchi@email.it', '+39-347-987654', TO_DATE('1987-07-29', 'YYYY-MM-DD'), 1, TO_DATE('2025-03-25', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Pierre', 'Martin', 'pierre.martin@email.fr', '+33-6-987654', TO_DATE('1975-09-17', 'YYYY-MM-DD'), 2, TO_DATE('2025-03-28', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Laura', 'Martinez', 'laura.martinez@email.es', '+34-655-987654', TO_DATE('1994-02-14', 'YYYY-MM-DD'), 3, TO_DATE('2025-04-01', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Andreas', 'Müller', 'andreas.mueller@email.de', '+49-151-987654', TO_DATE('1986-10-08', 'YYYY-MM-DD'), 4, TO_DATE('2025-04-03', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Dimitris', 'Georgiou', 'dimitris.g@email.gr', '+30-694-987654', TO_DATE('1983-03-22', 'YYYY-MM-DD'), 5, TO_DATE('2025-04-05', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Anna', 'Gruber', 'anna.gruber@email.at', '+43-650-987654', TO_DATE('1996-08-30', 'YYYY-MM-DD'), 6, TO_DATE('2025-04-08', 'YYYY-MM-DD'));

INSERT INTO CUSTOMERS (first_name, last_name, email, phone, birth_date, country_id, registration_date) 
VALUES ('Beat', 'Keller', 'beat.keller@email.ch', '+41-78-9876543', TO_DATE('1972-11-12', 'YYYY-MM-DD'), 7, TO_DATE('2025-04-10', 'YYYY-MM-DD'));

-- -----------------------------------------------------------------------------
-- 3. Populate HOTELS (10 Hotels, varied regions and star ratings)
-- -----------------------------------------------------------------------------
INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Hotel Colosseum', 4, 'Via dei Fori Imperiali, 12', 'Rome', 1);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Hotel Lumiere', 4, '15 Rue de la Paix', 'Paris', 2);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Hostal Del Sol', 3, 'Plaza Mayor, 5', 'Madrid', 3);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Berlin Central Inn', 3, 'Alexanderplatz, 8', 'Berlin', 4);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Athens View Hotel', 4, 'Acropolis Hill Rd, 1', 'Athens', 5);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Vienna Boutique Hotel', 4, 'Kärntner Straße, 24', 'Vienna', 6);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Zurich Lake View Hotel', 5, 'Talstrasse, 1', 'Zurich', 7);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Amsterdam Canal Inn', 3, 'Prinsengracht, 101', 'Amsterdam', 8);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('Lisboa Charm Hotel', 4, 'Rua Augusta, 45', 'Lisbon', 9);

INSERT INTO HOTELS (hotel_name, stars, address, city, country_id) 
VALUES ('London Tower Hotel', 4, 'Tower Hill, St Katharine''s Way', 'London', 10);

-- -----------------------------------------------------------------------------
-- 4. Populate TOUR_PACKAGES (10 Tour Packages)
-- -----------------------------------------------------------------------------
INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Grand Italian Escape', 'A breathtaking tour through Rome, Florence, and Venice exploring historic monuments and gourmet food.', 2499.00, 10, TO_DATE('2026-06-01', 'YYYY-MM-DD'), TO_DATE('2026-06-11', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Paris Romance & Culture', 'Spend 5 magical days touring the Eiffel Tower, Louvre Museum, and enjoying French fine dining.', 1799.00, 5, TO_DATE('2026-06-15', 'YYYY-MM-DD'), TO_DATE('2026-06-20', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Spanish Sun & Tapas', 'Discover vibrant cities of Madrid and Barcelona, cultural festivals, and delicious culinary traditions.', 2199.00, 8, TO_DATE('2026-07-01', 'YYYY-MM-DD'), TO_DATE('2026-07-09', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Bavarian Castles & Alps', 'Explore the historic Neuschwanstein castle, scenic Munich city streets, and hiking trails in the Alps.', 1950.00, 7, TO_DATE('2026-07-10', 'YYYY-MM-DD'), TO_DATE('2026-07-17', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Greek Island Odyssey', 'Cruise and explore Athens, Mykonos, and Santorini. Relax by blue waters and white houses.', 3199.00, 12, TO_DATE('2026-08-01', 'YYYY-MM-DD'), TO_DATE('2026-08-13', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Classical Vienna & Mozart', 'An architectural and classical music appreciation tour in the heart of Vienna.', 1399.00, 4, TO_DATE('2026-08-15', 'YYYY-MM-DD'), TO_DATE('2026-08-19', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Swiss Peak Explorer', 'Premium tour of Zurich, Lucerne, and skiing/boarding in the high peaks of Zermatt.', 3499.00, 9, TO_DATE('2026-09-01', 'YYYY-MM-DD'), TO_DATE('2026-09-10', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Amsterdam Tulip Tour', 'Cycle along historical canals and explore fields of tulips and windmill villages.', 1199.00, 4, TO_DATE('2026-09-12', 'YYYY-MM-DD'), TO_DATE('2026-09-16', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('Lisbon Coastal Jewel', 'Explore historical sea forts, ride yellow trams, and eat Portuguese custard tarts in Belém.', 1599.00, 6, TO_DATE('2026-10-05', 'YYYY-MM-DD'), TO_DATE('2026-10-11', 'YYYY-MM-DD'));

INSERT INTO TOUR_PACKAGES (package_name, description, price, duration_days, start_date, end_date) 
VALUES ('London Historic Highlights', 'Tour the Tower of London, Big Ben, Westminster Abbey, and enjoy traditional afternoon tea.', 2099.00, 7, TO_DATE('2026-10-15', 'YYYY-MM-DD'), TO_DATE('2026-10-22', 'YYYY-MM-DD'));

-- -----------------------------------------------------------------------------
-- 5. Populate TOUR_GUIDES (10 Tour Guides)
-- -----------------------------------------------------------------------------
INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Marco', 'Rossi', 'marco.rossi@guide.com', '+39-333-5551', TO_DATE('2020-03-01', 'YYYY-MM-DD'), 'Italian Art & History');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Sophie', 'Dubois', 'sophie.dubois@guide.com', '+33-6-5552', TO_DATE('2021-05-15', 'YYYY-MM-DD'), 'Museums & French Gastronomy');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Carlos', 'Gomez', 'carlos.gomez@guide.com', '+34-600-5553', TO_DATE('2019-11-20', 'YYYY-MM-DD'), 'Spanish History & Culture');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Lukas', 'Weber', 'lukas.weber@guide.com', '+49-170-5554', TO_DATE('2022-01-10', 'YYYY-MM-DD'), 'Bavarian Alps & Trekking');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Nikos', 'Papas', 'nikos.papas@guide.com', '+30-697-5555', TO_DATE('2018-04-12', 'YYYY-MM-DD'), 'Aegean Archaeology');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Hanna', 'Bauer', 'hanna.bauer@guide.com', '+43-664-5556', TO_DATE('2023-06-01', 'YYYY-MM-DD'), 'Austrian Classical Music');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Fritz', 'Steiner', 'fritz.steiner@guide.com', '+41-79-5557', TO_DATE('2020-09-18', 'YYYY-MM-DD'), 'Alpine Mountaineering & Skiing');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Emma', 'Veen', 'emma.veen@guide.com', '+31-6-5558', TO_DATE('2022-04-05', 'YYYY-MM-DD'), 'Dutch Architecture & Canals');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Joao', 'Santos', 'joao.santos@guide.com', '+351-912-5559', TO_DATE('2021-08-25', 'YYYY-MM-DD'), 'Portuguese Maritime History');

INSERT INTO TOUR_GUIDES (first_name, last_name, email, phone, hire_date, specialization) 
VALUES ('Arthur', 'Pendleton', 'arthur.pendleton@guide.com', '+44-7700-5550', TO_DATE('2017-02-14', 'YYYY-MM-DD'), 'British Royal History');

-- -----------------------------------------------------------------------------
-- 6. Populate BOOKINGS (20 Bookings)
-- -----------------------------------------------------------------------------
-- Format: customer_id, package_id, booking_date, travel_date, travelers, total_amount, status
INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (1, 1, TO_DATE('2025-05-01', 'YYYY-MM-DD'), TO_DATE('2026-06-01', 'YYYY-MM-DD'), 2, 4998.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (2, 2, TO_DATE('2025-05-05', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), 1, 1799.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (3, 1, TO_DATE('2025-05-10', 'YYYY-MM-DD'), TO_DATE('2026-06-01', 'YYYY-MM-DD'), 4, 9996.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (4, 3, TO_DATE('2025-05-12', 'YYYY-MM-DD'), TO_DATE('2026-07-01', 'YYYY-MM-DD'), 2, 4398.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (5, 3, TO_DATE('2025-05-15', 'YYYY-MM-DD'), TO_DATE('2026-07-01', 'YYYY-MM-DD'), 3, 6597.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (6, 4, TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2026-07-10', 'YYYY-MM-DD'), 1, 1950.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (7, 5, TO_DATE('2025-05-20', 'YYYY-MM-DD'), TO_DATE('2026-08-01', 'YYYY-MM-DD'), 2, 6398.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (8, 6, TO_DATE('2025-05-25', 'YYYY-MM-DD'), TO_DATE('2026-08-15', 'YYYY-MM-DD'), 2, 2798.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (9, 7, TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2026-09-01', 'YYYY-MM-DD'), 2, 6998.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (10, 8, TO_DATE('2025-06-05', 'YYYY-MM-DD'), TO_DATE('2026-09-12', 'YYYY-MM-DD'), 1, 1199.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (11, 9, TO_DATE('2025-06-10', 'YYYY-MM-DD'), TO_DATE('2026-10-05', 'YYYY-MM-DD'), 2, 3198.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (12, 10, TO_DATE('2025-06-12', 'YYYY-MM-DD'), TO_DATE('2026-10-15', 'YYYY-MM-DD'), 2, 4198.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (13, 1, TO_DATE('2025-06-15', 'YYYY-MM-DD'), TO_DATE('2026-06-01', 'YYYY-MM-DD'), 1, 2499.00, 'Pending');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (14, 2, TO_DATE('2025-06-18', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), 2, 3598.00, 'Pending');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (15, 3, TO_DATE('2025-06-20', 'YYYY-MM-DD'), TO_DATE('2026-07-01', 'YYYY-MM-DD'), 1, 2199.00, 'Cancelled');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (16, 5, TO_DATE('2025-06-22', 'YYYY-MM-DD'), TO_DATE('2026-08-01', 'YYYY-MM-DD'), 4, 12796.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (17, 7, TO_DATE('2025-06-25', 'YYYY-MM-DD'), TO_DATE('2026-09-01', 'YYYY-MM-DD'), 1, 3499.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (18, 8, TO_DATE('2025-06-28', 'YYYY-MM-DD'), TO_DATE('2026-09-12', 'YYYY-MM-DD'), 2, 2398.00, 'Cancelled');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (19, 9, TO_DATE('2025-06-30', 'YYYY-MM-DD'), TO_DATE('2026-10-05', 'YYYY-MM-DD'), 3, 4797.00, 'Confirmed');

INSERT INTO BOOKINGS (customer_id, package_id, booking_date, travel_date, number_of_travelers, total_amount, booking_status) 
VALUES (20, 10, TO_DATE('2025-07-01', 'YYYY-MM-DD'), TO_DATE('2026-10-15', 'YYYY-MM-DD'), 2, 4198.00, 'Confirmed');

-- -----------------------------------------------------------------------------
-- 7. Populate PAYMENTS (20 Payments mapping to bookings)
-- -----------------------------------------------------------------------------
-- Format: booking_id, payment_date, amount, payment_method, payment_status
INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (1, TO_DATE('2025-05-01', 'YYYY-MM-DD'), 4998.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (2, TO_DATE('2025-05-06', 'YYYY-MM-DD'), 1799.00, 'PayPal', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (3, TO_DATE('2025-05-10', 'YYYY-MM-DD'), 5000.00, 'Bank Transfer', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (3, TO_DATE('2025-05-15', 'YYYY-MM-DD'), 4996.00, 'Bank Transfer', 'Completed'); -- Second installment

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (4, TO_DATE('2025-05-12', 'YYYY-MM-DD'), 4398.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (5, TO_DATE('2025-05-16', 'YYYY-MM-DD'), 6597.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (6, TO_DATE('2025-05-19', 'YYYY-MM-DD'), 1950.00, 'PayPal', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (7, TO_DATE('2025-05-20', 'YYYY-MM-DD'), 6398.00, 'Bank Transfer', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (8, TO_DATE('2025-05-26', 'YYYY-MM-DD'), 2798.00, 'Cash', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (9, TO_DATE('2025-06-01', 'YYYY-MM-DD'), 6998.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (10, TO_DATE('2025-06-05', 'YYYY-MM-DD'), 1199.00, 'PayPal', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (11, TO_DATE('2025-06-11', 'YYYY-MM-DD'), 3198.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (12, TO_DATE('2025-06-12', 'YYYY-MM-DD'), 4198.00, 'Bank Transfer', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (13, TO_DATE('2025-06-15', 'YYYY-MM-DD'), 2499.00, 'Credit Card', 'Pending'); -- Pending booking, pending payment

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (14, TO_DATE('2025-06-18', 'YYYY-MM-DD'), 1000.00, 'Credit Card', 'Completed'); -- Partially paid booking

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (15, TO_DATE('2025-06-20', 'YYYY-MM-DD'), 2199.00, 'PayPal', 'Failed'); -- Failed payment leading to cancellation

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (16, TO_DATE('2025-06-22', 'YYYY-MM-DD'), 12796.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (17, TO_DATE('2025-06-25', 'YYYY-MM-DD'), 3499.00, 'Bank Transfer', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (18, TO_DATE('2025-06-28', 'YYYY-MM-DD'), 2398.00, 'PayPal', 'Refunded'); -- Refunded payment for cancelled booking

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (19, TO_DATE('2025-06-30', 'YYYY-MM-DD'), 4797.00, 'Credit Card', 'Completed');

INSERT INTO PAYMENTS (booking_id, payment_date, amount, payment_method, payment_status) 
VALUES (20, TO_DATE('2025-07-02', 'YYYY-MM-DD'), 4198.00, 'Credit Card', 'Completed');

-- -----------------------------------------------------------------------------
-- 8. Populate PACKAGE_HOTELS (Mapping packages to overnight accommodations)
-- -----------------------------------------------------------------------------
-- Each package is allocated nights in hotels
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (1, 1, 10); -- Grand Italian -> Hotel Colosseum
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (2, 2, 5);  -- Paris Romance -> Hotel Lumiere
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (3, 3, 8);  -- Spanish Sun -> Hostal Del Sol
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (4, 4, 7);  -- Bavarian Castles -> Berlin Central Inn
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (5, 5, 12); -- Greek Odyssey -> Athens View Hotel
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (6, 6, 4);  -- Classical Vienna -> Vienna Boutique
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (7, 7, 9);  -- Swiss Peak -> Zurich Lake View
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (8, 8, 4);  -- Amsterdam Tulip -> Amsterdam Canal Inn
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (9, 9, 6);  -- Lisbon Coastal -> Lisboa Charm Hotel
INSERT INTO PACKAGE_HOTELS (package_id, hotel_id, nights) VALUES (10, 10, 7);-- London Historic -> London Tower Hotel

-- -----------------------------------------------------------------------------
-- 9. Populate PACKAGE_GUIDES (Mapping packages to guides with roles)
-- -----------------------------------------------------------------------------
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (1, 1, 'Lead Guide');       -- Italy -> Marco
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (1, 2, 'Cultural Expert');  -- Italy -> Sophie (co-guiding)
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (2, 2, 'Lead Guide');       -- France -> Sophie
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (3, 3, 'Lead Guide');       -- Spain -> Carlos
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (4, 4, 'Lead Guide');       -- Germany -> Lukas
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (5, 5, 'Lead Guide');       -- Greece -> Nikos
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (6, 6, 'Lead Guide');       -- Austria -> Hanna
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (7, 7, 'Lead Guide');       -- Switzerland -> Fritz
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (8, 8, 'Lead Guide');       -- Netherlands -> Emma
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (9, 9, 'Lead Guide');       -- Portugal -> Joao
INSERT INTO PACKAGE_GUIDES (package_id, guide_id, role) VALUES (10, 10, 'Lead Guide');     -- UK -> Arthur

-- Commit all changes
COMMIT;
