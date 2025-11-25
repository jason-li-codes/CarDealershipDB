-- drop the database if it exists, then create a new one
DROP DATABASE IF EXISTS CarDealershipDatabase;
CREATE DATABASE CarDealershipDatabase;

-- switch to created database
USE CarDealershipDatabase;

-- dealerships table
CREATE TABLE dealerships(
	DealershipID int NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `Name` varchar(50) NOT NULL,
    Address varchar(50) NOT NULL,
    Phone varchar(12) NOT NULL);

-- vehicles table
CREATE TABLE vehicles(
	VIN varchar(20) NOT NULL PRIMARY KEY,
    Make varchar(50) NOT NULL,
    Model varchar(50) NOT NULL,
    `Year` smallint NOT NULL,
    Color varchar(20) NOT NULL,
    Mileage int NOT NULL,
    Price decimal(10, 2) NOT NULL,
    Sold boolean NOT NULL);

-- inventory table, referencing previous tables
CREATE TABLE inventory(
    DealershipID int NOT NULL,
    VIN varchar(20) NOT NULL PRIMARY KEY,
    FOREIGN KEY (DealershipID) REFERENCES dealerships(DealershipID),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));

-- sales contract table
CREATE TABLE sales_contracts(
	ContractID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    VIN varchar(20) NOT NULL,
    SaleDate DATE NOT NULL,
    CustomerName varchar(100) NOT NULL,
    SalePrice decimal(10, 2) NOT NULL,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));

-- lease contract table
CREATE TABLE lease_contracts(
	ContractID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    VIN varchar(20) NOT NULL,
    LeaseStartDate DATE NOT NULL,
    LeaseEndDate DATE NOT NULL,
    CustomerName varchar(100) NOT NULL,
    LeasePayment decimal(10, 2) NOT NULL,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));

INSERT INTO dealerships (Name, Address, Phone) 
VALUES
	('City Motors', '123 Main St, Springfield', '555-0101'),
	('Auto World', '456 Elm St, Springfield', '555-0102'),
	('Premium Cars', '789 Oak St, Springfield', '555-0103'),
	('SuperDrive Autos', '101 Pine St, Shelbyville', '555-0104'),
	('Luxury Rides', '202 Maple St, Shelbyville', '555-0105'),
	('Fast Lane Autos', '303 Birch St, Capital City', '555-0106'),
	('EcoCars', '404 Cedar St, Capital City', '555-0107');

INSERT INTO vehicles (VIN, Make, Model, Year, Color, Mileage, Price, Sold) 
VALUES
	-- City Motors
	('1A2B3C4D5E6F7G8H9I0J', 'Toyota', 'Camry', 2020, 'Blue', 25000, 22000.00, TRUE),   -- Sold
	('1B2C3D4E5F6G7H8I9J0K', 'Honda', 'Civic', 2021, 'Red', 15000, 18000.00, FALSE),   -- Available
	-- Auto World
	('2A3B4C5D6E7F8G9H0J1K', 'Ford', 'Fusion', 2019, 'White', 30000, 21000.00, TRUE),    -- Sold
	('2B3C4D5E6F7G8H9I0J1L', 'Chevrolet', 'Malibu', 2021, 'Silver', 12000, 19500.00, FALSE), -- Available
	-- Premium Cars
	('3A4B5C6D7E8F9G0H1J2K', 'BMW', '328i', 2022, 'Black', 8000, 35000.00, TRUE),    -- Sold
	('3B4C5D6E7F8G9H0I1J2L', 'Audi', 'A4', 2021, 'Grey', 18000, 32000.00, FALSE),   -- Available
	('3C4D5E6F7G8H9I0J1K2L', 'Mercedes', 'C-Class', 2020, 'White', 22000, 37000.00, TRUE),  -- Sold
	-- SuperDrive Autos
	('4A5B6C7D8E9F0G1H2J3K', 'Nissan', 'Altima', 2020, 'Green', 22000, 21000.00, FALSE), -- Available
	('4B5C6D7E8F9G0H1I2J3L', 'Hyundai', 'Sonata', 2021, 'Blue', 10000, 23000.00, TRUE),   -- Sold
	('4C5D6E7F8G9H0I1J2K3L', 'Kia', 'Optima', 2021, 'Yellow', 12000, 24000.00, FALSE), -- Available
	-- Luxury Rides
	('5A6B7C8D9E0F1G2H3J4K', 'Lexus', 'ES350', 2021, 'Red', 13000, 45000.00, TRUE),   -- Sold
	('5B6C7D8E9F0G1H2I3J4L', 'Porsche', 'Panamera', 2022, 'Silver', 5000, 75000.00, FALSE), -- Available
	('5C7D8E9F0G1H2I3J4K5L', 'Jaguar', 'XF', 2021, 'Black', 10000, 50000.00, TRUE),    -- Sold
	-- Fast Lane Autos
	('6A7B8C9D0E1F2G3H4J5K', 'Tesla', 'Model 3', 2023, 'White', 8000, 55000.00, TRUE),   -- Sold
	('6B7C8D9E0F1G2H3I4J5L', 'Ford', 'Mustang', 2022, 'Red', 12000, 35000.00, FALSE),   -- Available
	('6C7D8E9F0G1H2I3J4K5L', 'Chevrolet', 'Corvette', 2021, 'Blue', 5000, 65000.00, TRUE), -- Sold
	-- EcoCars
	('7A8B9C0D1E2F3G4H5J6K', 'Toyota', 'Prius', 2022, 'Green', 7000, 27000.00, FALSE),   -- Available
	('7B8C9D0E1F2G3H4I5J6L', 'Honda', 'Insight', 2023, 'White', 4000, 28000.00, TRUE),   -- Sold
	('7C9D0E1F2G3H4I5J6K7L', 'Nissan', 'Leaf', 2021, 'Blue', 15000, 23000.00, FALSE);    -- Available

INSERT INTO inventory (DealershipID, VIN) 
VALUES
	-- City Motors
	(1, '1A2B3C4D5E6F7G8H9I0J'),   -- Toyota Camry
	(1, '1B2C3D4E5F6G7H8I9J0K'),   -- Honda Civic
	-- Auto World
	(2, '2A3B4C5D6E7F8G9H0J1K'),   -- Ford Fusion
	(2, '2B3C4D5E6F7G8H9I0J1L'),   -- Chevrolet Malibu
	-- Premium Cars
	(3, '3A4B5C6D7E8F9G0H1J2K'),   -- BMW 328i
	(3, '3B4C5D6E7F8G9H0I1J2L'),   -- Audi A4
	(3, '3C4D5E6F7G8H9I0J1K2L'),   -- Mercedes C-Class
	-- SuperDrive Autos
	(4, '4A5B6C7D8E9F0G1H2J3K'),   -- Nissan Altima
	(4, '4B5C6D7E8F9G0H1I2J3L'),   -- Hyundai Sonata
	(4, '4C5D6E7F8G9H0I1J2K3L'),   -- Kia Optima
	-- Luxury Rides
	(5, '5A6B7C8D9E0F1G2H3J4K'),   -- Lexus ES350
	(5, '5B6C7D8E9F0G1H2I3J4L'),   -- Porsche Panamera
	(5, '5C7D8E9F0G1H2I3J4K5L'),   -- Jaguar XF
	-- Fast Lane Autos
	(6, '6A7B8C9D0E1F2G3H4J5K'),   -- Tesla Model 3
	(6, '6B7C8D9E0F1G2H3I4J5L'),   -- Ford Mustang
	(6, '6C7D8E9F0G1H2I3J4K5L'),   -- Chevrolet Corvette
	-- EcoCars
	(7, '7A8B9C0D1E2F3G4H5J6K'),   -- Toyota Prius
	(7, '7B8C9D0E1F2G3H4I5J6L'),   -- Honda Insight
	(7, '7C9D0E1F2G3H4I5J6K7L');   -- Nissan Leaf

INSERT INTO sales_contracts (VIN, SaleDate, CustomerName, SalePrice) 
VALUES
	-- Sold Vehicles
	('1A2B3C4D5E6F7G8H9I0J', '2023-08-15', 'John Doe', 22000.00),
	('2A3B4C5D6E7F8G9H0J1K', '2023-07-12', 'Alice Johnson', 21000.00),
	('3A4B5C6D7E8F9G0H1J2K', '2023-06-25', 'Mike Brown', 35000.00),
	('3C4D5E6F7G8H9I0J1K2L', '2023-09-05', 'Sarah Lee', 37000.00),
	('5A6B7C8D9E0F1G2H3J4K', '2023-05-10', 'Laura White', 45000.00),
	('6A7B8C9D0E1F2G3H4J5K', '2023-10-01', 'David Green', 55000.00),
	('5C7D8E9F0G1H2I3J4K5L', '2023-07-30', 'Paul Harris', 50000.00);

INSERT INTO lease_contracts (VIN, LeaseStartDate, LeaseEndDate, CustomerName, LeasePayment) VALUES
	-- Leased Vehicles
	('1B2C3D4E5F6G7H8I9J0K', '2023-05-01', '2024-05-01', 'Tom Smith', 300.00),
	('2B3C4D5E6F7G8H9I0J1L', '2023-03-20', '2024-03-20', 'Jessica Taylor', 350.00),
	('4A5B6C7D8E9F0G1H2J3K', '2023-04-01', '2024-04-01', 'Daniel Williams', 330.00),
	('7B8C9D0E1F2G3H4I5J6L', '2023-06-10', '2024-06-10', 'Emma Clark', 320.00);CREATE TABLE dealerships(  DealershipID int NOT NULL AUTO_INCREMENT PRIMARY KEY,     `Name` varchar(50) NOT NULL,     Address varchar(50) NOT NULL,     Phone varchar(12) NOT NULL)
