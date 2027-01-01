/*
============================================================
Create Database and Schemas
============================================================
Script Purpose:
    This script creates a database named 'DataWarehouse'
    and three schemas (bronze, silver, and gold) to support
    the Medallion Architecture.

    - Bronze: Stores raw data from source systems.
    - Silver: Stores cleaned, standardized, and transformed data.
    - Gold:   Stores business-ready data for reporting and analytics.

Note:
    Running this script will drop the 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
============================================================
*/

-- Switch to the system database to create a new database.
USE master;
GO

-- Drop  and recreate the 'DataWarehouse' database 
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN 
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO

-- Create the DataWarehouse database.
CREATE DATABASE DataWarehouse;
GO

-- Switch to the newly created DataWarehouse database.
USE DataWarehouse;
GO

-- Create the Bronze schema for raw, unprocessed source data.
CREATE SCHEMA bronze;
GO

-- Create the Silver schema for cleaned and transformed data.
CREATE SCHEMA silver;
GO

-- Create the Gold schema for business-ready data and analytics.
CREATE SCHEMA gold;
GO
