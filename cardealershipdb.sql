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
	VIN varchar(17) NOT NULL PRIMARY KEY,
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
    VIN varchar(17) NOT NULL PRIMARY KEY,
    FOREIGN KEY (DealershipID) REFERENCES dealerships(DealershipID),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));

-- sales contract table
CREATE TABLE sales_contracts(
	ContractID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    VIN varchar(17) NOT NULL,
    SaleDate DATE NOT NULL,
    CustomerName varchar(100) NOT NULL,
    SalePrice decimal(10, 2) NOT NULL,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));

-- lease contract table
CREATE TABLE lease_contracts(
	ContractID INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    VIN varchar(17) NOT NULL,
    LeaseStartDate DATE NOT NULL,
    LeaseEndDate DATE NOT NULL,
    CustomerName varchar(100) NOT NULL,
    MonthlyPayment decimal(10, 2) NOT NULL,
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN));