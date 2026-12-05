CREATE DATABASE hotel_management;
USE hotel_management;
CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 customer_name VARCHAR(50) NOT NULL,
 age INT,
 gender VARCHAR(10),
 city VARCHAR(30)
);
CREATE TABLE rooms (
 room_id INT PRIMARY KEY,
 room_type VARCHAR(30) NOT NULL,
 price_per_day DECIMAL(10,2),
 floor_no INT,
 room_status VARCHAR(20)
);
CREATE TABLE bookings (
 booking_id INT PRIMARY KEY,
 customer_id INT,
 room_id INT,
 check_in_date DATE,
 check_out_date DATE,
 booking_status VARCHAR(20),
 FOREIGN KEY (customer_id)
 REFERENCES customers(customer_id),
 FOREIGN KEY (room_id)
 REFERENCES rooms(room_id)
);
CREATE TABLE services (
 service_id INT PRIMARY KEY,
 service_name VARCHAR(50) NOT NULL,
 service_charge DECIMAL(10,2)
);
CREATE TABLE booking_services (
 booking_service_id INT PRIMARY KEY,
 booking_id INT,
 service_id INT,
 quantity INT,
 service_date DATE,
 FOREIGN KEY (booking_id)
 REFERENCES bookings(booking_id),
 FOREIGN KEY (service_id)
 REFERENCES services(service_id)
);
INSERT INTO customers VALUES
(1, 'Ravi', 28, 'Male', 'Hyderabad'),
(2, 'Priya', 32, 'Female', 'Vijayawada'),
(3, 'Kiran', 24, 'Male', 'Hyderabad'),
(4, 'Sneha', 29, 'Female', 'Chennai'),
(5, 'Arjun', 35, 'Male', 'Bengaluru'),
(6, 'Divya', 26, 'Female', 'Hyderabad'),
(7, 'Manoj', 41, 'Male', 'Chennai'),
(8, 'Ananya', 30, 'Female', 'Vijayawada'),
(9, 'Suresh', 38, 'Male', 'Bengaluru'),
(10, 'Keerthi', 23, 'Female', 'Hyderabad');
INSERT INTO rooms VALUES
(101, 'Single', 1500, 1, 'Available'),
(102, 'Double', 2500, 1, 'Booked'),
(103, 'Deluxe', 4000, 2, 'Booked'),
(104, 'Suite', 6500, 3, 'Available'),
(105, 'Double', 2800, 2, 'Available'),
(106, 'Deluxe', 4500, 3, 'Booked'),
(107, 'Suite', 7500, 4, 'Available'),
(108, 'Single', 1800, 1, 'Available'),
(109, 'Deluxe', 5000, 3, 'Booked'),
(110, 'Double', 3000, 2, 'Available');
INSERT INTO bookings VALUES
(201, 1, 102, '2026-01-10', '2026-01-12', 'Completed'),
(202, 2, 103, '2026-01-15', '2026-01-18', 'Completed'),
(203, 3, 101, '2026-02-05', '2026-02-07', 'Cancelled'),
(204, 4, 106, '2026-02-10', '2026-02-13', 'Completed'),
(205, 5, 104, '2026-03-01', '2026-03-04', 'Confirmed'),
(206, 1, 105, '2026-03-10', '2026-03-12', 'Completed'),
(207, 6, 102, '2026-03-15', '2026-03-17', 'Confirmed'),
(208, 7, 107, '2026-04-01', '2026-04-05', 'Confirmed'),
(209, 8, 109, '2026-04-05', '2026-04-08', 'Completed'),
(210, 9, 110, '2026-04-10', '2026-04-12', 'Completed'),
(211, 2, 103, '2026-04-15', '2026-04-17', 'Confirmed'),
(212, 4, 106, '2026-04-20', '2026-04-23', 'Completed'),
(213, 10, 108, '2026-05-01', '2026-05-03', 'Cancelled'),
(214, 5, 104, '2026-05-05', '2026-05-09', 'Completed'),
(215, 1, 105, '2026-05-10', '2026-05-12', 'Confirmed');
INSERT INTO services VALUES
(1, 'Laundry', 300),
(2, 'Food', 500),
(3, 'Spa', 1500),
(4, 'Airport Pickup', 1000),
(5, 'Room Cleaning', 200),
(6, 'Gym', 400),
(7, 'Swimming Pool', 600);
INSERT INTO booking_services VALUES
(1, 201, 1, 2, '2026-01-10'),
(2, 201, 2, 3, '2026-01-11'),
(3, 202, 3, 1, '2026-01-16'),
(4, 204, 2, 2, '2026-02-11'),
(5, 204, 4, 1, '2026-02-10'),
(6, 205, 1, 3, '2026-03-02'),
(7, 206, 2, 4, '2026-03-11'),
(8, 207, 5, 2, '2026-03-16'),
(9, 208, 3, 2, '2026-04-02'),
(10, 209, 4, 1, '2026-04-06'),
(11, 210, 2, 3, '2026-04-11'),
(12, 211, 1, 2, '2026-04-16'),
(13, 212, 5, 4, '2026-04-21'),
(14, 214, 3, 1, '2026-05-06'),
(15, 215, 2, 2, '2026-05-11');
SELECT * FROM customers;
SELECT * FROM rooms;
SELECT * FROM bookings;
SELECT * FROM services;
SELECT * FROM booking_services;

-- WHERE clause – 5 questions
-- 1. Display all customers who belong to Hyderabad.
SELECT CUSTOMER_ID,CUSTOMER_NAME FROM CUSTOMERS WHERE CITY='HYDERABAD';
-- 2. Display all rooms where the price per day is greater than ₹3,000.
SELECT ROOM_ID,ROOM_TYPE FROM ROOMS WHERE PRICE_PER_DAY>3000;
-- 3. Display all rooms that are currently Available.
SELECT * FROM ROOMS WHERE ROOM_STATUS='AVAILABLE';
-- 4. Display bookings made between January 1, 2026 and February 28, 2026.
SELECT * FROM BOOKINGS WHERE CHECK_IN_DATE BETWEEN '2026-01-01' AND '2026-02-28';
-- 5. Display female customers whose age is greater than 25.
SELECT * FROM CUSTOMERS WHERE GENDER='FEMALE' AND AGE>25;
-- GROUP BY clause – 5 questions
-- 1. Find the total number of customers in each city.
SELECT CITY,COUNT(*) AS CUSTOMERS_IN_EACH_CITY FROM CUSTOMERS
GROUP BY CITY;
-- 2. Find the total number of bookings for each booking status.
SELECT BOOKING_STATUS,COUNT(*) AS EACH_BOOKING_STATUS FROM BOOKINGS
GROUP BY BOOKING_STATUS;
-- 3. Calculate the average room price for each room type.
SELECT ROOM_TYPE,AVG(PRICE_PER_DAY) AS AVERAGE_PRICES FROM ROOMS
GROUP BY ROOM_TYPE;
-- 4. Find the total quantity of services used for each service.
SELECT SERVICE_ID,SUM(QUANTITY)AS TOTAL_QUANTITY_SERVICE_USED FROM BOOKING_SERVICES
GROUP BY SERVICE_ID;
-- 5. Calculate the total number of bookings made for each room.
SELECT ROOM_ID,COUNT(*) AS TOTAL_BOOKINGS FROM BOOKINGS
GROUP BY ROOM_ID;
-- HAVING clause – 5 questions
-- 1. Display cities having more than two customers.
SELECT CITY,COUNT(*) AS CUSTOMERS_IN_EACH_CITY FROM CUSTOMERS
GROUP BY CITY HAVING CUSTOMERS_IN_EACH_CITY>2;
-- 2. Display booking statuses having more than one booking.
SELECT BOOKING_STATUS,COUNT(*) AS EACH_BOOKING_STATUS FROM BOOKINGS
GROUP BY BOOKING_STATUS HAVING EACH_BOOKING_STATUS>1;
-- 3. Display room types whose average price is greater than ₹3,000.
SELECT ROOM_TYPE,AVG(PRICE_PER_DAY) AS AVERAGE_PRICES FROM ROOMS
GROUP BY ROOM_TYPE HAVING AVERAGE_PRICES>3000;
-- 4. Display services whose total quantity used is greater than two.
SELECT SERVICE_ID,SUM(QUANTITY)AS TOTAL_QUANTITY_SERVICE_USED FROM BOOKING_SERVICES
GROUP BY SERVICE_ID HAVING TOTAL_QUANTITY_SERVICE_USED>2;
-- 5. Display rooms that have received more than one booking.
SELECT ROOM_ID,COUNT(*) AS TOTAL_BOOKINGS FROM BOOKINGS
GROUP BY ROOM_ID HAVING TOTAL_BOOKINGS>1;
-- ORDER BY clause – 5 questions
-- 1. Display all customers in alphabetical order of their names.
SELECT * FROM CUSTOMERS ORDER BY CUSTOMER_NAME ASC;
-- 2. Display rooms in descending order of their price per day.
SELECT * FROM ROOMS ORDER BY PRICE_PER_DAY DESC;
-- 3. Display bookings in descending order of check-in date.
SELECT * FROM BOOKINGS ORDER BY CHECK_IN_DATE DESC;
-- 4. Display services in ascending order of their service charges.
SELECT * FROM SERVICES ORDER BY SERVICE_CHARGE ASC;
-- 5. Display customers in ascending order of city 
SELECT * FROM CUSTOMERS ORDER BY CITY ASC;
-- 6 DISPLAY CUSTOMERS IN DECENDING ORDER OF AGE
SELECT * FROM CUSTOMERS ORDER BY AGE DESC;