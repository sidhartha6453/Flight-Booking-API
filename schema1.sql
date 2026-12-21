CREATE DATABASE IF NOT EXISTS airportSmgmt;
USE airportSmgmt;

CREATE TABLE airports(
	airport_id INT PRIMARY KEY AUTO_INCREMENT,
    airport_name VARCHAR(100) NOT NULL,
    airport_code CHAR(3) NOT NULL UNIQUE,
    city VARCHAR(100) NOT NULL
);

CREATE TABLE flights(
	flight_id INT PRIMARY KEY AUTO_INCREMENT,
    dep_airport_id INT NOT NULL, arr_airport_id INT NOT NULL,
    dep_time DATETIME NOT NULL, arr_time DATETIME NOT NULL,
    capacity INT NOT NULL,
	FOREIGN KEY(dep_airport_id) REFERENCES airports(airport_id),
    FOREIGN KEY(arr_airport_id) REFERENCES airports(airport_id),
    -- Both airport IDs reference airports. This prevents inserting an airport ID that does not exist in the airport table.
	-- Before flights, we must create airports table as these two keys reference to airports -> "referential integrity"
    CHECK(arr_time > dep_time),
	CHECK(dep_airport_id <> arr_airport_id), # <> = !=
    CHECK(capacity > 0)
);

CREATE TABLE passengers(
	passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL
);

CREATE TABLE bookings(
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    booking_status VARCHAR(20) NOT NULL,
    booking_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
	
	active_passenger_id INT
    GENERATED ALWAYS AS ( -- GENERATED COLUMNS - new concept
        CASE
            WHEN booking_status <> 'CANCELLED'
            	THEN passenger_id -- If booking isn't cancelled → return passenger_id; else null.
            ELSE NULL
        END
    ) STORED,
	
    FOREIGN KEY(passenger_id)
    REFERENCES passengers(passenger_id),
    FOREIGN KEY(flight_id)
    REFERENCES flights(flight_id),
    
    UNIQUE(active_passenger_id, flight_id)
    -- Earlier version: Only writing UNIQUE(passenger_id, flight_id) prevented double booking by mistake.
    -- Loop hole: Suppose earlier booking was cancelled. This will prohibit next time booking.
	-- So we implemented active_passenger_id, "GENERATED ALWAYS AS (... STORED,".

	CHECK(
		booking_status IN ('CANCELLED', 'PENDING', 'CONFIRMED')
	)
);
