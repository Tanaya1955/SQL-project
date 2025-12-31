select * from cabs;
select * from bookings;
select * from feedback;
select * from drivers;
select * from customers;

-- hello :>

-- 1. Monitor ongoing and completed bookings.
-- List all bookings with their current status
SELECT 
    booking_id, 
    customer_id, 
    driver_id, 
    cab_id, 
    pickup_location, 
    dropoff_location, 
    booking_time, 
    status 
FROM Bookings;



-- 2. Track customer preferences and behavior.
-- Most frequent pickup and dropoff locations for each customer
SELECT 
    c.customer_id, 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    b.pickup_location,
    b.dropoff_location,
    COUNT(*) AS ride_count
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, b.pickup_location, b.dropoff_location
ORDER BY c.customer_id, ride_count DESC;

-- Number of completed and cancelled bookings for each customer
SELECT 
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN b.status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN b.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM Customers c
LEFT JOIN Bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id;


-- 3. Evaluate driver efficiency and performance.
-- Show total trips completed and average rating per driver
SELECT 
    d.driver_id, 
    CONCAT(d.first_name, ' ', d.last_name) AS driver_name,
    COUNT(b.booking_id) AS total_trips,
    AVG(f.rating) AS avg_rating
FROM Drivers d
LEFT JOIN Bookings b ON d.driver_id = b.driver_id AND b.status = 'Completed'
LEFT JOIN Feedback f ON b.booking_id = f.booking_id AND f.rating IS NOT NULL
GROUP BY d.driver_id;


-- Identify drivers with below average rating (consider average < 3.5 as low)
SELECT 
    d.driver_id, 
    CONCAT(d.first_name, ' ', d.last_name) AS driver_name,
    AVG(f.rating) AS avg_rating
FROM Drivers d
JOIN Bookings b ON d.driver_id = b.driver_id
JOIN Feedback f ON b.booking_id = f.booking_id AND f.rating IS NOT NULL
GROUP BY d.driver_id
HAVING avg_rating < 3.5;


-- 4. Analyze revenue trends based on fares and trip details.
-- Total monthly revenue and average fare per trip
SELECT
    DATE_FORMAT(booking_time, '%Y-%m') AS month,
    SUM(fare) AS total_revenue,
    AVG(fare) AS avg_fare_per_trip
FROM Bookings
WHERE status = 'Completed' AND fare IS NOT NULL
GROUP BY month
ORDER BY month;

-- Revenue and average fare per cab type
SELECT
    c.vehicle_type,
    SUM(b.fare) AS total_revenue,
    AVG(b.fare) AS avg_fare
FROM Bookings b
JOIN Cabs c ON b.cab_id = c.cab_id
WHERE b.status = 'Completed'
GROUP BY c.vehicle_type;


-- 5. Identify operational bottlenecks and areas for improvement.
-- Find locations with highest average waiting time (booking_time to trip_start_time)
SELECT 
    pickup_location,
    AVG(TIMESTAMPDIFF(MINUTE, booking_time, trip_start_time)) AS avg_wait_time
FROM Bookings
WHERE status = 'Completed' AND trip_start_time IS NOT NULL
GROUP BY pickup_location
ORDER BY avg_wait_time DESC;

-- Most common cancellation reasons
SELECT
    cancellation_reason,
    COUNT(*) AS num_cancelled
FROM Feedback
WHERE cancellation_reason IS NOT NULL
GROUP BY cancellation_reason
ORDER BY num_cancelled DESC;

-- Find if short trips (<=5 km) significantly contribute to revenue
SELECT
    CASE WHEN distance_km <= 5 THEN 'Short Trip (<=5km)' ELSE 'Longer Trip' END AS trip_type,
    COUNT(*) AS num_trips,
    SUM(fare) AS total_revenue
FROM Bookings
WHERE status='Completed' AND distance_km IS NOT NULL
GROUP BY trip_type;


-- Practical subquery examples

-- [A] Finding above-average fares: List bookings with fare above overall average
SELECT 
    booking_id, fare 
FROM Bookings 
WHERE fare > (SELECT AVG(fare) FROM Bookings WHERE fare IS NOT NULL);

-- [B] Customers who have never completed a booking
SELECT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM Customers c
WHERE c.customer_id NOT IN (
    SELECT DISTINCT customer_id FROM Bookings WHERE status='Completed'
);

-- [C] Customers who have both completed and cancelled bookings
SELECT DISTINCT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1 FROM Bookings b WHERE b.customer_id = c.customer_id AND b.status = 'Completed'
)
AND EXISTS (
    SELECT 1 FROM Bookings b WHERE b.customer_id = c.customer_id AND b.status = 'Cancelled'
);

-- [D] Top performing routes (by total completed fares above average)
SELECT 
    pickup_location, dropoff_location, SUM(fare) AS total_fare
FROM Bookings 
WHERE status='Completed'
GROUP BY pickup_location, dropoff_location
HAVING total_fare > (SELECT AVG(sub_fare) FROM (SELECT SUM(fare) AS sub_fare FROM Bookings WHERE status='Completed' GROUP BY pickup_location, dropoff_location) avg_fares)
ORDER BY total_fare DESC;

-- [E] Recent customers (booked in last 30 days)
SELECT DISTINCT c.customer_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
WHERE b.booking_time > DATE_SUB(NOW(), INTERVAL 30 DAY); 
