-- 1. Get all dealerships
SELECT
	*
FROM
	dealerships;

-- 2. Find all vehicles for a specific dealership
SELECT
	*
FROM
	vehicles;

-- 3. Find a car by VIN
SELECT 
	*
FROM
	vehicles
WHERE
	VIN = '3A4B5C6D7E8F9G0H1J2K';

-- 4. Find the dealership where a certain car is located, by VIN
SELECT
	*
FROM
	dealerships d 
	JOIN
		inventory i ON (d.dealershipid = i.dealershipid)
WHERE
	VIN = '3A4B5C6D7E8F9G0H1J2K';

-- 5. Find all Dealerships that have a certain car type
SELECT
	d.dealershipid,
    d.`name`,
    d.address,
    d.phone,
    v.vin,
    v.make,
    v.model,
    v.`Year`,
    v.color,
    v.mileage,
    v.price,
    v.sold
    
FROM
	dealerships d
    JOIN
		inventory i ON (d.dealershipid = i.dealershipid)
	JOIN
		vehicles v ON (i.vin = v.vin)
WHERE
	v.make = "Ford";
        
-- 6. Get all sales information for a specific dealer for a specific date range
SELECT 
    sc.contractid AS SalesContractID,
    v.vin,
    v.make,
    v.model,
    v.`Year`,
    v.color,
    v.mileage,
    sc.saledate,
    sc.customername,
    sc.saleprice,
    d.dealershipid,
    d.`Name` AS DealershipName,
    d.address AS DealershipAddress,
    d.phone AS DealershipPhone
FROM 
    sales_contracts sc
	JOIN 
		vehicles v ON (sc.vin = v.vin)
	JOIN 
		inventory i ON (v.vin = i.vin)
	JOIN 
		dealerships d ON (i.dealershipid = d.dealershipid)
WHERE 
    d.dealershipid = 6
    AND sc.saledate BETWEEN '2020-01-01' AND '2025-01-01';