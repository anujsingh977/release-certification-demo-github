IF DB_ID('ReleaseDemo') IS NULL CREATE DATABASE ReleaseDemo;
GO
USE ReleaseDemo;
GO
IF OBJECT_ID('dbo.SchemaVersion', 'U') IS NULL
BEGIN
  CREATE TABLE dbo.SchemaVersion (VersionNo int NOT NULL PRIMARY KEY, AppliedAt datetime2 NOT NULL DEFAULT SYSUTCDATETIME());
END;
IF OBJECT_ID('dbo.Customers', 'U') IS NULL
BEGIN
  CREATE TABLE dbo.Customers (CustomerId varchar(20) NOT NULL PRIMARY KEY, CustomerName nvarchar(150) NOT NULL);
END;
IF OBJECT_ID('dbo.Orders', 'U') IS NULL
BEGIN
  CREATE TABLE dbo.Orders (OrderId varchar(20) NOT NULL PRIMARY KEY, CustomerId varchar(20) NOT NULL, Symbol varchar(20) NOT NULL, Quantity int NOT NULL, CONSTRAINT FK_Orders_Customers FOREIGN KEY (CustomerId) REFERENCES dbo.Customers(CustomerId));
END;
IF NOT EXISTS (SELECT 1 FROM dbo.SchemaVersion WHERE VersionNo = 1) INSERT dbo.SchemaVersion(VersionNo) VALUES (1);
GO

