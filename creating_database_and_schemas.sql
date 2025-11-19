/*
=============================================================
Create Database and Schemas
=============================================================
Script Purpose:
    This script creates a new database named 'GroceryStoreData' after checking if it already exists. 
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas 
    within the database: 'bronze', 'silver', and 'gold'.
	
WARNING:
    Running this script will drop the entire 'GroceryStoreData' database if it exists. 
    All data in the database will be permanently deleted. Proceed with caution 
    and ensure you have proper backups before running this script.
*/

USE master;
GO

-- Drop and recreate the 'GroceryStoreData' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'GroceryStoreData')
BEGIN
	ALTER DATABASE GroceryStoreData SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE GroceryStoreData;
END;
GO

-- Create the 'GroceryStoreData' database
CREATE DATABASE GroceryStoreData;
GO

USE GroceryStoreData;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO