-- This script creates all required tables for the GroceryStoreData analytics database
-- and loads data into them using BULK INSERT from CSV files. Each table corresponds
-- to a different business entity (customers, products, sales, etc.). The BULK INSERT
-- commands import data efficiently from flat files into SQL Server for analysis.


CREATE TABLE dbo.categories (
	CategoryID		TINYINT,
	CategoryName	NVARCHAR(50)
);

BULK INSERT dbo.categories
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\categories.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);



CREATE TABLE dbo.cities (
	CityID			TINYINT,
	CityName		NVARCHAR(50),
	Zipcode			INT,
	CountryID		TINYINT
);

BULK INSERT dbo.cities
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\cities.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);



CREATE TABLE dbo.countries (
	CountryID		TINYINT,
	CountryName		NVARCHAR(50),
	CountryCode		NVARCHAR(50)
);

BULK INSERT dbo.countries
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\countries.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);




CREATE TABLE dbo.customers (
	CustomerID		INT,
	FirstName		NVARCHAR(50),
	MiddleInitial	NVARCHAR(50),
	LastName		NVARCHAR(50),
	CityID			SMALLINT,
	HomeAddress		NVARCHAR(50)
);

BULK INSERT dbo.customers
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\customers.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);




CREATE TABLE dbo.employees (
	EmployeeID		SMALLINT,
	FirstName		NVARCHAR(50),
	MiddleInitial	NVARCHAR(50),
	LastName		NVARCHAR(50),
	BirthDate		DATETIME2(7),
	Gender			NVARCHAR(50),
	CityID			SMALLINT,
	HireDate		DATETIME2(7)
);

BULK INSERT dbo.employees
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\employees.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);



CREATE TABLE dbo.products (
	ProductID		INT,
	ProductName		NVARCHAR(50),
	Price			FLOAT,
	CategoryID		SMALLINT,
	Class			NVARCHAR(50),
	ModifyDate		DATETIME,
	Resistant		NVARCHAR(50),
	IsAllergic		NVARCHAR(50),
	VitalityDays	FLOAT
);

BULK INSERT dbo.products
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\products.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);



CREATE TABLE dbo.sales (
	SalesID		INT PRIMARY KEY,
	SalesPersonID INT,
	CustomerID INT,
	ProductID INT,
	Quantity INT,
	Discount DECIMAL(10, 6),
	TotalPrice DECIMAL(12, 6),
	SalesDate DATETIME,
	TransactionNumber NVARCHAR(100)
);

BULK INSERT dbo.sales
FROM 'C:\Ryan Data\Documents\Data Analyst Projects Files\SQL Projects\MS SQL Server\Grocery Store Sales Project\archive (7)\sales.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    TABLOCK,
    BATCHSIZE = 50000  -- insert 50k rows per batch
);
