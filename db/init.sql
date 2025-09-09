CREATE TABLE trips (
 id SERIAL PRIMARY KEY,
 city TEXT NOT NULL,
 minutes INT NOT NULL,
 fare NUMERIC(6,2) NOT NULL
);

INSERT INTO trips (city, minutes, fare) VALUES
('Charlotte', 12, 12.50),
('Charlotte', 21, 20.00),
('New York', 9, 10.90),
('New York', 26, 27.10),
('San Francisco', 11, 11.20),
('San Francisco', 28, 29.30),
('Raleigh', 20, 15.50),
('Raleigh', 10, 10.00),
('Washington DC', 30, 35.00),
('Washington DC', 25, 26.50),
('Los Angeles', 11, 18.00),
('Los Angeles', 28, 45.00),
('Tallahassee', 4, 3.50),
('Tallahassee', 30, 27.50),
('Las Vegas', 10, 20.00),
('Las Vegas', 16, 32.00),
('Phoenix', 5, 4.50),
('Phoenix', 28, 25.00);