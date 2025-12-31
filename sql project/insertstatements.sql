INSERT INTO Customers (first_name, last_name, phone_number, email, date_registered, is_active) VALUES
('John', 'Smith', '+1234567890', 'john.smith@email.com', '2025-09-20', TRUE),
('Sarah', 'Johnson', '+1234567891', 'sarah.johnson@email.com', '2025-09-21', TRUE),
('Michael', 'Brown', '+1234567892', 'michael.brown@email.com', '2025-09-22', TRUE),
('Emma', 'Davis', '+1234567893', 'emma.davis@email.com', '2025-09-23', TRUE),
('Robert', 'Wilson', '+1234567894', 'robert.wilson@email.com', '2025-09-24', TRUE),
('Lisa', 'Anderson', '+1234567895', 'lisa.anderson@email.com', '2025-09-25', TRUE),
('David', 'Taylor', '+1234567896', 'david.taylor@email.com', '2025-10-01', TRUE),
('Jennifer', 'Martinez', '+1234567897', 'jennifer.martinez@email.com', '2025-10-05', TRUE);
select* from customers;

INSERT INTO Drivers (firsdriverst_name, last_name, phone_number, email, license_number, date_joined, is_active, total_trips, average_rating) VALUES
('James', 'Miller', '+1987654321', 'james.miller@driver.com', 'DL001234567', '2025-09-15', TRUE, 25, 4.2),
('Maria', 'Lopez', '+1987654322', 'maria.lopez@driver.com', 'DL001234568', '2025-09-16', TRUE, 30, 4.5),
('William', 'Clark', '+1987654323', 'william.clark@driver.com', 'DL001234569', '2025-09-17', TRUE, 22, 2.8),
('Patricia', 'Lewis', '+1987654324', 'patricia.lewis@driver.com', 'DL001234570', '2025-09-18', TRUE, 28, 4.7),
('Thomas', 'Walker', '+1987654325', 'thomas.walker@driver.com', 'DL001234571', '2025-09-19', TRUE, 35, 4.1),
('Linda', 'Hall', '+1987654326', 'linda.hall@driver.com', 'DL001234572', '2025-09-20', TRUE, 18, 2.9);

INSERT INTO Cabs (driver_id, vehicle_type, vehicle_number, vehicle_model, is_available) VALUES
(1, 'Sedan', 'CAB001A', 'Toyota Camry 2023', TRUE),
(2, 'SUV', 'CAB002B', 'Honda CR-V 2023', TRUE),
(3, 'Sedan', 'CAB003C', 'Nissan Altima 2022', TRUE),
(4, 'Premium', 'CAB004D', 'BMW 3 Series 2024', TRUE),
(5, 'SUV', 'CAB005E', 'Toyota RAV4 2023', TRUE),
(6, 'Hatchback', 'CAB006F', 'Honda Civic 2022', TRUE);

INSERT INTO Bookings (customer_id, driver_id, cab_id, pickup_location, dropoff_location, booking_time, trip_start_time, trip_end_time, status, fare, distance_km) VALUES
-- September 2025
(1, 1, 1, 'Downtown', 'Airport', '2025-09-20 08:30:00', '2025-09-20 08:35:00', '2025-09-20 09:15:00', 'Completed', 45.50, 25.3),
(2, 2, 2, 'Airport', 'Downtown', '2025-09-21 14:20:00', '2025-09-21 14:25:00', '2025-09-21 15:05:00', 'Completed', 47.20, 25.3),
(3, 3, 3, 'Mall', 'Home', '2025-09-22 19:45:00', '2025-09-22 19:50:00', '2025-09-22 20:10:00', 'Completed', 22.30, 8.5),
(4, 4, 4, 'Office', 'Restaurant', '2025-09-23 12:30:00', '2025-09-23 12:35:00', '2025-09-23 12:50:00', 'Completed', 15.80, 5.2),
(5, 5, 5, 'Hotel', 'Conference Center', '2025-09-24 09:00:00', '2025-09-24 09:05:00', '2025-09-24 09:25:00', 'Completed', 18.90, 7.1),
(6, 6, 6, 'Home', 'Airport', '2025-09-25 06:15:00', NULL, NULL, 'Cancelled', NULL, NULL),
(1, 1, 1, 'Downtown', 'Mall', '2025-09-26 16:00:00', '2025-09-26 16:08:00', '2025-09-26 16:35:00', 'Completed', 28.70, 12.4),
(2, 2, 2, 'Airport', 'Hotel', '2025-09-27 22:30:00', NULL, NULL, 'Cancelled', NULL, NULL),
(3, 3, 3, 'Mall', 'Home', '2025-09-28 15:45:00', '2025-09-28 15:52:00', '2025-09-28 16:15:00', 'Completed', 25.40, 9.8),
(4, 4, 4, 'Office', 'Airport', '2025-09-29 17:20:00', NULL, NULL, 'Cancelled', NULL, NULL),

-- October 2025
(5, 5, 5, 'Home', 'Office', '2025-10-01 07:45:00', '2025-10-01 07:48:00', '2025-10-01 08:15:00', 'Completed', 32.10, 13.2),
(6, 6, 6, 'Office', 'Home', '2025-10-02 18:30:00', '2025-10-02 18:35:00', '2025-10-02 19:00:00', 'Completed', 31.80, 13.2),
(1, 1, 1, 'Mall', 'Restaurant', '2025-10-03 13:20:00', '2025-10-03 13:25:00', '2025-10-03 13:45:00', 'Completed', 16.50, 6.1),
(2, 2, 2, 'Airport', 'Hotel', '2025-10-04 11:10:00', '2025-10-04 11:15:00', '2025-10-04 11:45:00', 'Completed', 42.30, 18.7),
(3, 3, 3, 'Downtown', 'Airport', '2025-10-05 05:30:00', '2025-10-05 05:40:00', '2025-10-05 06:20:00', 'Completed', 44.20, 25.3),
(4, 4, 4, 'Mall', 'Downtown', '2025-10-06 14:15:00', '2025-10-06 14:20:00', '2025-10-06 14:50:00', 'Completed', 26.80, 11.5),

-- November 2025
(5, 5, 5, 'Office', 'Mall', '2025-11-01 16:45:00', '2025-11-01 16:50:00', '2025-11-01 17:15:00', 'Completed', 23.70, 9.2),
(6, 6, 6, 'Home', 'Airport', '2025-11-02 07:00:00', '2025-11-02 07:08:00', '2025-11-02 07:50:00', 'Completed', 46.90, 25.3),
(1, 1, 1, 'Airport', 'Downtown', '2025-11-03 20:30:00', '2025-11-03 20:35:00', '2025-11-03 21:15:00', 'Completed', 45.10, 25.3),
(2, 2, 2, 'Downtown', 'Mall', '2025-11-04 12:00:00', '2025-11-04 12:05:00', '2025-11-04 12:30:00', 'Completed', 27.40, 12.4),
(3, 3, 3, 'Home', 'Mall', '2025-11-05 10:30:00', '2025-11-05 10:35:00', '2025-11-05 11:00:00', 'Completed', 28.70, 12.4),
(4, 4, 4, 'Mall', 'Restaurant', '2025-11-06 19:15:00', '2025-11-06 19:20:00', '2025-11-06 19:40:00', 'Completed', 17.20, 6.5),

-- December 2025
(5, 5, 5, 'Downtown', 'Office', '2025-12-01 14:45:00', '2025-12-01 14:50:00', '2025-12-01 15:10:00', 'Completed', 21.60, 8.3),
(6, 6, 6, 'Airport', 'Home', '2025-12-02 16:20:00', '2025-12-02 16:25:00', '2025-12-02 17:00:00', 'Completed', 39.80, 17.2),
(1, 1, 1, 'Downtown', 'City Outskirts', '2025-12-03 09:30:00', '2025-12-03 09:35:00', '2025-12-03 11:15:00', 'Completed', 89.50, 45.2),
(2, 2, 2, 'Airport', 'Neighboring City', '2025-12-04 06:45:00', '2025-12-04 06:50:00', '2025-12-04 08:30:00', 'Completed', 125.30, 62.8),
(3, 3, 3, 'Mall', 'Resort Area', '2025-12-05 11:20:00', '2025-12-05 11:25:00', '2025-12-05 13:10:00', 'Completed', 98.70, 52.1),
(4, 4, 4, 'Home', 'Hospital', '2025-12-10 15:30:00', '2025-12-10 15:35:00', '2025-12-10 16:00:00', 'Completed', 33.50, 12.8),

-- January 2026
(5, 5, 5, 'Office', 'Station', '2026-01-05 08:15:00', '2026-01-05 08:20:00', '2026-01-05 08:45:00', 'Completed', 24.80, 9.5),
(6, 6, 6, 'Station', 'Mall', '2026-01-10 13:40:00', '2026-01-10 13:45:00', '2026-01-10 14:10:00', 'Completed', 19.20, 7.3),
(1, 1, 1, 'Mall', 'Office', '2026-01-15 09:25:00', '2026-01-15 09:30:00', '2026-01-15 09:55:00', 'Completed', 21.40, 8.1),
(2, 2, 2, 'Downtown', 'Airport', '2026-01-20 05:45:00', '2026-01-20 05:50:00', '2026-01-20 06:30:00', 'Completed', 43.60, 24.1),
(3, 3, 3, 'Home', 'Shopping Center', '2026-01-25 17:10:00', '2026-01-25 17:15:00', '2026-01-25 17:35:00', 'Completed', 18.90, 6.8),
(4, 4, 4, 'Airport', 'Business District', '2026-01-30 10:00:00', '2026-01-30 10:05:00', '2026-01-30 10:40:00', 'Completed', 35.70, 15.3);


INSERT INTO Feedback (booking_id, customer_id, driver_id, rating, comment, feedback_date, cancellation_reason) VALUES
(1, 1, 1, 4, 'Good service, on time', '2025-09-20 09:20:00', NULL),
(2, 2, 2, 5, 'Excellent driver, very courteous', '2025-09-21 15:10:00', NULL),
(3, 3, 3, 2, 'Driver was rude and car was not clean', '2025-09-22 20:15:00', NULL),
(4, 4, 4, 5, 'Perfect ride, highly recommend', '2025-09-23 12:55:00', NULL),
(5, 5, 5, 4, 'Good experience overall', '2025-09-24 09:30:00', NULL),
(6, 6, 6, NULL, NULL, '2025-09-25 06:20:00', 'Driver was too late'),
(7, 1, 1, 4, 'Smooth ride as always', '2025-09-26 16:40:00', NULL),
(8, 2, 2, NULL, NULL, '2025-09-27 22:35:00', 'Found alternative transport'),
(9, 3, 3, 3, 'Average service', '2025-09-28 16:20:00', NULL),
(10, 4, 4, NULL, NULL, '2025-09-29 17:25:00', 'Emergency came up'),
(11, 5, 5, 4, 'Reliable service', '2025-10-01 08:20:00', NULL),
(12, 6, 6, 4, 'Good return trip', '2025-10-02 19:05:00', NULL),
(13, 1, 1, 5, 'Excellent service', '2025-10-03 13:50:00', NULL),
(14, 2, 2, 3, 'Okay ride but traffic was bad', '2025-10-04 11:50:00', NULL),
(15, 3, 3, 2, 'Driver seemed inexperienced', '2025-10-05 06:25:00', NULL),
(16, 4, 4, 5, 'Premium service as expected', '2025-10-06 14:55:00', NULL),
(17, 5, 5, 4, 'Good ride to the mall', '2025-11-01 17:20:00', NULL),
(18, 6, 6, 4, 'Comfortable SUV ride', '2025-11-02 07:55:00', NULL),
(19, 1, 1, 3, 'Average experience', '2025-11-03 21:20:00', NULL),
(20, 2, 2, 4, 'Reliable as always', '2025-11-04 12:35:00', NULL),
(21, 3, 3, 4, 'Weekend service was good', '2025-11-05 11:05:00', NULL),
(22, 4, 4, 2, 'Not satisfied with service', '2025-11-06 19:45:00', NULL),
(23, 5, 5, 4, 'Weekend rides are convenient', '2025-12-01 15:15:00', NULL),
(24, 6, 6, 5, 'Excellent weekend service', '2025-12-02 17:05:00', NULL),
(25, 1, 1, 5, 'Long trip handled very well', '2025-12-03 11:20:00', NULL),
(26, 2, 2, 5, 'Great for long distance travel', '2025-12-04 08:35:00', NULL),
(27, 3, 3, 4, 'Good for resort trip', '2025-12-05 13:15:00', NULL),
(28, 4, 4, 4, 'Hospital visit made easy', '2025-12-10 16:05:00', NULL),
(29, 5, 5, 4, 'Quick office commute', '2026-01-05 08:50:00', NULL),
(30, 6, 6, 3, 'Decent service', '2026-01-10 14:15:00', NULL),
(31, 1, 1, 5, 'Professional driver', '2026-01-15 10:00:00', NULL),
(32, 2, 2, 4, 'Early morning airport ride', '2026-01-20 06:35:00', NULL),
(33, 3, 3, 4, 'Good shopping trip', '2026-01-25 17:40:00', NULL),
(34, 4, 4, 5, 'Business trip was perfect', '2026-01-30 10:45:00', NULL);



