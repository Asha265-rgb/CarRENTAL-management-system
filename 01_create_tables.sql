
    CREATE DATABASE CarRentalDB;

USE CarRentalDB;

CREATE TABLE Car (
    CarID INT IDENTITY(1,1) PRIMARY KEY,
    CarModel VARCHAR(100) NOT NULL,
    Manufacturer VARCHAR(100),
    Year INT CHECK (Year >= 2017 AND Year <= 2025),
    Color VARCHAR(50),
    RentalRate DECIMAL(10,2) NOT NULL CHECK (RentalRate >= 0),
    Availability BIT NOT NULL DEFAULT 1,
    LocationID INT NULL,
    CONSTRAINT FK_Car_Location FOREIGN KEY (LocationID) REFERENCES Location(LocationID)
);


CREATE TABLE Location (
    LocationID INT IDENTITY(1,1) PRIMARY KEY,
    LocationName VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    ContactNumber VARCHAR(30)
);

CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(150),
    PhoneNumber VARCHAR(30),
    Address VARCHAR(255)
);

CREATE TABLE Rental (
    RentalID INT IDENTITY(1,1) PRIMARY KEY,
    CarID INT NOT NULL,
    CustomerID INT NOT NULL,
    RentalStartDate DATE NOT NULL,
    RentalEndDate DATE NOT NULL,
    TotalAmount DECIMAL(12,2) NULL,
    CONSTRAINT FK_Rental_Car FOREIGN KEY (CarID) REFERENCES Car(CarID),
    CONSTRAINT FK_Rental_Customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT CHK_RentalDates CHECK (RentalEndDate >= RentalStartDate)
);

CREATE TABLE Payment (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    RentalID INT NOT NULL,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(12,2) NOT NULL CHECK (Amount >= 0),
    PaymentMethod VARCHAR(50),
    CONSTRAINT FK_Payment_Rental FOREIGN KEY (RentalID) REFERENCES Rental(RentalID)
);
CREATE TABLE Insurance (
    InsuranceID INT IDENTITY(1,1) PRIMARY KEY,
    CarID INT NOT NULL,
    InsuranceProvider VARCHAR(150),
    PolicyNumber VARCHAR(100),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    CONSTRAINT FK_Insurance_Car FOREIGN KEY (CarID) REFERENCES Car(CarID),
    CONSTRAINT CHK_InsuranceDates CHECK (EndDate >= StartDate)
);

CREATE TABLE Reservation (
    ReservationID INT IDENTITY(1,1) PRIMARY KEY,
    CarID INT NOT NULL,
    CustomerID INT NOT NULL,
    ReservationDate DATE NOT NULL,
    PickupDate DATE NOT NULL,
    ReturnDate DATE NOT NULL,
    Status VARCHAR(30) DEFAULT 'Booked', -- e.g., Booked, Cancelled, Completed
    CONSTRAINT FK_Reservation_Car FOREIGN KEY (CarID) REFERENCES Car(CarID),
    CONSTRAINT FK_Reservation_Customer FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT CHK_ReservationDates CHECK (ReturnDate >= PickupDate)
);

CREATE TABLE Maintenance (
    MaintenanceID INT IDENTITY(1,1) PRIMARY KEY,
    CarID INT NOT NULL,
    MaintenanceDate DATE NOT NULL,
    Description VARCHAR(500),
    Cost DECIMAL(12,2) CHECK (Cost >= 0),
    CONSTRAINT FK_Maintenance_Car FOREIGN KEY (CarID) REFERENCES Car(CarID)
);

