
Introduction

This project implements a Car Rental Management System using Microsoft SQL Server.
It demonstrates database design, relationships, CRUD operations, and advanced SQL features (joins, subqueries, and user-defined functions).

The system manages cars, customers, rentals, reservations, payments, insurance policies, maintenance history, and rental locations.

2. Objectives

Design a normalized database for car rentals.

Define relationships and constraints between tables.

Perform CRUD (Create, Read, Update, Delete) operations.

Demonstrate advanced SQL techniques:

Joins

Subqueries

Aggregations

User-Defined Functions (UDFs)

Views

3. Database Design Overview
Entities / Tables
Table Name	Description	Primary Key
Car	Stores car details and rental rate.	CarID
Customer	Stores customer personal details.	CustomerID
Rental	Records rental transactions for each customer and car.	RentalID
Payment	Stores payments made per rental.	PaymentID
Insurance	Stores insurance policy details for each car.	InsuranceID
Reservation	Handles car reservations before rental.	ReservationID
Maintenance	Records car maintenance activities and costs.	MaintenanceID
Location	Represents rental locations/branches.	LocationID
4. Relationships and Cardinalities
Relationship	Type	Description
Customer → Rental	1 : M	A customer can have multiple rentals.
Car → Rental	1 : M	A car can be rented many times.
Rental → Payment	1 : M	A rental can have multiple payments.
Car → Insurance	1 : M	A car can have multiple insurance policies.
Car → Maintenance	1 : M	A car can have many maintenance records.
Car → Reservation	1 : M	A car can have many reservations.
Customer → Reservation	1 : M	A customer can make multiple reservations.
Location → Car	1 : M	Each car is associated with one location.

All relationships are implemented using foreign keys.

5. SQL Components
a) Database Creation

Database name: CarRentalDB

Includes CREATE DATABASE, USE, and CREATE TABLE statements.

b) Constraints

Primary Keys: Automatically generated using IDENTITY(1,1)

Foreign Keys: Enforce referential integrity

CHECK Constraints: Validate date ranges and numeric limits

DEFAULT Values: Used for status and availability fields

c) CRUD Operations

INSERT: 5 sample rows added per table.

SELECT: Retrieve car, customer, rental, and payment details.

UPDATE: Modify availability, reservation dates, etc.

DELETE: Safely remove maintenance or reservation records.

d) User Defined Functions (UDFs)

fn_CalculateRentalDays(@StartDate, @EndDate)
→ Returns the number of rental days (inclusive).

fn_CalculateTotalAmount(@StartDate, @EndDate, @Rate)
→ Returns the computed total amount (days × rate).

e) Advanced Queries

Filtering cars by rate and availability

Joining cars, customers, and rentals

Summarizing total payments per car

Subqueries to identify frequent customers

Aggregates using SUM(), GROUP BY, HAVING

f) Views

vw_RentalOverview — combines Rental, Customer, and Car details for reporting.

6. How to Run the Project

Open SSMS (SQL Server Management Studio).

Create a new query window.

Copy and paste the contents of CarRentalManagementSystem.sql.

Execute the script (F5).

The database, tables, and sample data will be created automatically.

Expand the CarRentalDB database → verify tables and data.

7. Database Diagram

To generate the diagram:

In SSMS: Expand CarRentalDB → Database Diagrams.

Choose New Database Diagram.

Select all 8 tables and click Add.

SSMS will automatically draw relationships (from foreign keys).

Adjust layout neatly.

Right-click diagram → Copy Diagram to Clipboard → paste into Word or an image file.

Include this diagram in your submission.

8. Example Outputs
Query	Example Result
SELECT * FROM Car	Lists all cars with model, color, rate, availability.
SELECT * FROM vw_RentalOverview	Combines car, customer, and rental info.
SELECT dbo.fn_CalculateRentalDays('2025-09-01','2025-09-05')	Returns 5.
SELECT dbo.fn_CalculateTotalAmount('2025-09-01','2025-09-05',3500)	Returns 17500.00.