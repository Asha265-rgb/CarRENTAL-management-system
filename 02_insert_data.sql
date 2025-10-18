
INSERT INTO Car (CarModel, Manufacturer, Year, Color, RentalRate, Availability) VALUES
('Corolla','Toyota',2018,'White',40.00,1),
('Civic','Honda',2019,'Black',45.00,1),
('Model S','Tesla',2021,'Red',120.00,1),
('RAV4','Toyota',2020,'Blue',60.00,1),
('Escape','Ford',2017,'Silver',50.00,1);

INSERT INTO Customer (FirstName, LastName, Email, PhoneNumber, Address) VALUES
('Asha','Gale','asha.gale@example.com','+254700111222','Ndagani, Chuka'),
('Brian','Mwangi','brian.mwangi@example.com','+254700333444','Nairobi'),
('Catherine','Otieno','catherine.otieno@example.com','+254700555666','Mombasa'),
('David','Kimani','david.kimani@example.com','+254700777888','Kisumu'),
('Eunice','Wanjiru','eunice.wanjiru@example.com','+254700999000','Embu');

INSERT INTO Location (LocationName, Address, ContactNumber) VALUES
('Downtown Branch', '123 Main St, Nairobi', '+254700111222'),
('Airport Branch', 'Jomo Kenyatta Airport Rd', '+254700333444'),
('Westside Branch', '45 West Ave', '+254700555666'),
('Eastside Branch', '88 East Lane', '+254700777888'),
('Uptown Branch', '9 High St', '+254700999000');


INSERT INTO Rental (CarID, CustomerID, RentalStartDate, RentalEndDate, TotalAmount) VALUES
(1, 1, '2025-09-01', '2025-09-05', NULL), 
(2, 2, '2025-09-10', '2025-09-12', NULL), 
(3, 3, '2025-08-15', '2025-08-20', NULL), 
(4, 4, '2025-10-01', '2025-10-03', NULL), 
(5, 5, '2025-10-05', '2025-10-07', NULL); 

INSERT INTO Payment (RentalID, PaymentDate, Amount, PaymentMethod)
VALUES
(3, '2025-09-01', 17500.00, 'Card'),
(4, '2025-09-10', 8400.00, 'Cash'),
(5, '2025-08-15', 33000.00, 'Card'),
(6, '2025-10-01', 9000.00, 'Mobile Money'),
(7, '2025-10-05', 28500.00, 'Card');

INSERT INTO Insurance (CarID, InsuranceProvider, PolicyNumber, StartDate, EndDate) VALUES
(1, 'Old Mutual', 'POL10001', '2025-01-01', '2025-12-31'),
(2, 'Britam', 'POL10002', '2025-03-01', '2026-02-28'),
(3, 'Jubilee', 'POL10003', '2025-06-01', '2026-05-31'),
(4, 'CIC', 'POL10004', '2025-05-01', '2025-11-30'),
(5, 'Pioneer', 'POL10005', '2025-07-01', '2026-06-30');

INSERT INTO Reservation (CarID, CustomerID, ReservationDate, PickupDate, ReturnDate, Status) VALUES
(1, 2, '2025-08-20', '2025-09-01', '2025-09-05', 'Completed'),
(2, 3, '2025-09-05', '2025-09-10', '2025-09-12', 'Completed'),
(3, 4, '2025-08-01', '2025-08-15', '2025-08-20', 'Completed'),
(4, 5, '2025-09-28', '2025-10-01', '2025-10-03', 'Booked'),
(5, 1, '2025-10-01', '2025-10-05', '2025-10-07', 'Booked');

INSERT INTO Maintenance (CarID, MaintenanceDate, Description, Cost) VALUES
(1, '2025-07-10', 'Oil change & filter', 5000.00),
(2, '2025-06-20', 'Brake pads replacement', 12000.00),
(3, '2025-05-15', 'Tire rotation & balancing', 4000.00),
(4, '2025-04-10', 'Battery replacement', 9000.00),
(5, '2025-03-05', 'Engine check', 15000.00);


