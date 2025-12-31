create database CabSystem;

use CabSystem;

-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,
    date_registered DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- Create Drivers table  
CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,
    license_number VARCHAR(20) NOT NULL,
    date_joined DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    total_trips INT DEFAULT 0,
    average_rating DECIMAL(3,2) DEFAULT 0.00
);

-- Create Cabs table
CREATE TABLE Cabs (
    cab_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_id INT,
    vehicle_type VARCHAR(20) NOT NULL,
    vehicle_number VARCHAR(15) NOT NULL,
    vehicle_model VARCHAR(50) NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);

-- Create Bookings table
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    driver_id INT,
    cab_id INT,
    pickup_location VARCHAR(100) NOT NULL,
    dropoff_location VARCHAR(100) NOT NULL,
    booking_time DATETIME NOT NULL,
    trip_start_time DATETIME,
    trip_end_time DATETIME,
    status VARCHAR(20) NOT NULL,
    fare DECIMAL(10,2),
    distance_km DECIMAL(6,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id),
    FOREIGN KEY (cab_id) REFERENCES Cabs(cab_id)
);

-- Create Feedback table
CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    customer_id INT NOT NULL,
    driver_id INT NOT NULL,
    rating INT,
    comment TEXT,
    feedback_date DATETIME NOT NULL,
    cancellation_reason VARCHAR(200),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (driver_id) REFERENCES Drivers(driver_id)
);
