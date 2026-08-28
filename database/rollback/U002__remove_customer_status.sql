USE ReleaseDemo;
GO
IF OBJECT_ID('dbo.CK_Customers_Status', 'C') IS NOT NULL ALTER TABLE dbo.Customers DROP CONSTRAINT CK_Customers_Status;
IF OBJECT_ID('dbo.DF_Customers_Status', 'D') IS NOT NULL ALTER TABLE dbo.Customers DROP CONSTRAINT DF_Customers_Status;
IF COL_LENGTH('dbo.Customers', 'Status') IS NOT NULL ALTER TABLE dbo.Customers DROP COLUMN Status;
DELETE FROM dbo.SchemaVersion WHERE VersionNo = 2;
GO

