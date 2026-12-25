/*
============================================================
Create Database and Schemas
============================================================
Script Perpose :
	This script create a new database named 'DataWarehouse' after checking if it already exists.
	if database is exist then it will drop and recreate. Additionally the script sets up three schemas within the database : 'bronze', 'silver' and 'gold'.
WARNING :
	Running this script will drop entier 'DataWarehouse' database it it exists.
	All data in database will be permenently deleted. Proceed with caution and ensure you have proper backup before runnign this script.
*/

USE master;

GO

-- Drop and recreate the 'DataWarehouse' database

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
	ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
GO

-- Create Database 'DataWarehouse'
CREATE DATABASE DataWarehouse;
GO

USE datawarehouse;
GO

-- Create schemas

CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
