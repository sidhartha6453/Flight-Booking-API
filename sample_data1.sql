USE airportSmgmt;

INSERT INTO airports (airport_name, airport_code, city)
VALUES
('Netaji Subhas Chandra Bose International Airport', 'CCU', 'Kolkata'),
('Indira Gandhi International Airport', 'DEL', 'Delhi'),
('Chhatrapati Shivaji Maharaj International Airport', 'BOM', 'Mumbai');

INSERT INTO flights
(dep_airport_id, arr_airport_id, dep_time, arr_time, capacity)
VALUES
(1, 2, '2027-01-10 09:00:00', '2027-01-10 11:15:00', 180),
(2, 3, '2027-01-11 14:00:00', '2027-01-11 16:10:00', 180);

INSERT INTO passengers (name, email, phone)
VALUES
('Rahul Sharma', 'rahul@example.com', '9876543210'),
('Priya Verma', 'priya@example.com', '9876543211'),
('Arjun Das', 'arjun@example.com', '9876543212');

INSERT INTO bookings
(passenger_id, flight_id, booking_status)
VALUES
(1, 1, 'CONFIRMED'),
(2, 1, 'CONFIRMED'),
(3, 2, 'CONFIRMED');
