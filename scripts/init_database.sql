USE master;
GO

-- Drop the database if it exists
DROP DATABASE IF EXISTS DataWarehouse;
GO

-- Create a fresh database
CREATE DATABASE DataWarehouse;
GO

-- Switch to the new database
USE DataWarehouse;
GO

-- Create each schema in a separate batch
--CREATE SCHEMA bronze;
--GO

-- Uncomment these if you also want silver and gold
 --CREATE SCHEMA silver;
 --GO
 --CREATE SCHEMA gold;
 --GO

-- Verify the current database and its schemas
SELECT DB_NAME() AS current_database;

SELECT name
FROM sys.schemas
WHERE name IN ('bronze', 'silver', 'gold');
