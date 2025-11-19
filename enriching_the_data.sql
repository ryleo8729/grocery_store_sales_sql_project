/* 
After having all the tables brought into the Database from csv files, 
I am going to transform and enrich the data in the following ways that I feel would be useful 

	1. Add an 'ActualTotalPrice' column since the 'TotalPrice' column is empty
	2. Delete the 'TotalPrice' column
	3. Add 'TotalPriceBeforeDiscount' column
*/

--1.

SELECT 
	*,
	s.Quantity * p.Price AS ActualTotalPrice
FROM [GroceryStoreData].[dbo].[sales] s
LEFT JOIN [GroceryStoreData].[dbo].[products] p
	ON s.ProductID = p.ProductID

ALTER TABLE [GroceryStoreData].[dbo].[sales]
ADD ActualTotalPrice DECIMAL(18, 6); 

UPDATE s
SET ActualTotalPrice = s.Quantity * p.Price
FROM [GroceryStoreData].[dbo].[sales] s
LEFT JOIN [GroceryStoreData].[dbo].[products] p
    ON s.ProductID = p.ProductID;

SELECT *
FROM [GroceryStoreData].[dbo].[sales]

--2.

ALTER TABLE [GroceryStoreData].[dbo].[sales]
DROP COLUMN TotalPrice;

SELECT *
FROM [GroceryStoreData].[dbo].[sales]

--3. 

ALTER TABLE [GroceryStoreData].[dbo].[sales]
ADD TotalPriceBeforeDiscount DECIMAL(18, 6)

UPDATE s
SET TotalPriceBeforeDiscount = ActualTotalPrice / (1 - Discount)
FROM [GroceryStoreData].[dbo].[sales] s

-- The dataset is ready for EDA
