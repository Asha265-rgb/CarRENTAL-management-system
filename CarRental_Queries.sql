

-- View all cars
SELECT * FROM Car;

-- View all customers
SELECT * FROM Customer;

-- View rentals with car and customer names
SELECT r.RentalID, c.FirstName + ' ' + c.LastName AS CustomerName, ca.CarModel, 
       r.RentalStartDate, r.RentalEndDate, r.TotalAmount
FROM Rental r
JOIN Customer c ON r.CustomerID = c.CustomerID
JOIN Car ca ON r.CarID = ca.CarID;

-- View all payments
SELECT * FROM Payment ORDER BY PaymentDate DESC;

-----------------------------
-- 2. UPDATE QUERIES
-----------------------------

-- Update a car’s availability to unavailable
UPDATE Car
SET Availability = 0
WHERE CarID = 2;

-- Update customer phone number
UPDATE Customer
SET PhoneNumber = '+254711000999'
WHERE CustomerID = 3;

-- Update total amount of a rental
UPDATE Rental
SET TotalAmount = 20000
WHERE RentalID = 1;

-----------------------------
-- 3. DELETE QUERIES
-----------------------------

-- Delete a maintenance record
DELETE FROM Maintenance WHERE MaintenanceID = 2;

-- Delete a reservation
DELETE FROM Reservation WHERE ReservationID = 4;

-----------------------------
-- 4. ADVANCED QUERIES
-----------------------------

-- a) Filtering and Sorting: Show available cars below Ksh 5000
SELECT CarID, CarModel, Manufacturer, RentalRate
FROM Car
WHERE Availability = 1 AND RentalRate < 5000
ORDER BY RentalRate ASC;

-- b) JOIN: Show total amount each customer has spent
SELECT c.FirstName + ' ' + c.LastName AS CustomerName, SUM(r.TotalAmount) AS TotalSpent
FROM Customer c
JOIN Rental r ON c.CustomerID = r.CustomerID
GROUP BY c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

-- c) SUBQUERY: List cars that have never been rented
SELECT CarModel
FROM Car
WHERE CarID NOT IN (SELECT CarID FROM Rental);

-----------------------------
-- 5. USER DEFINED FUNCTION
-----------------------------

-- Function to calculate rental days
CREATE OR ALTER FUNCTION dbo.fn_RentalDays(@StartDate DATE, @EndDate DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(DAY, @StartDate, @EndDate) + 1;
END;
GO

-- Use the function
SELECT RentalID, dbo.fn_RentalDays(RentalStartDate, RentalEndDate) AS RentalDays
FROM Rental;


