/*
==========================================================================
Creating Database 'DataWarehouse' and Schemas for Bronze, Silver and Gold 
==========================================================================
Scrip Puropose :
	This Script Creates a new database named DataWarehouse after checking If It already Exists or not, If It exists it will be dropped then recreated.
	Additionally, The Script is Creating 3 Schemas within The database 'bronze','silver' & 'gold' 

Warning :
	Running this Script may Premanantly Delete the whole database if it already exists so Proceed with caution and make sure you hava a backups before running this script. 

*/

IF EXISTS (SELECT 1 from sys.databases WHERE name = 'DataWarehouse')
BEGIN
	Alter DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
	DROP DATABASE DataWarehouse;
END;
Go
	
-- Creating The DataWarehouse Database
CREATE DATABASE DataWarehouse;

USE DataWarehouse;
GO

-- Creating The Schemas

CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
