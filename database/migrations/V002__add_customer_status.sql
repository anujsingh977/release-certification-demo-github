USE ReleaseDemo;
GO
IF COL_LENGTH('dbo.Customers', 'Status') IS NULL
BEGIN
  ALTER TABLE dbo.Customers ADD Status varchar(20) NOT NULL CONSTRAINT DF_Customers_Status DEFAULT 'ACTIVE';
  ALTER TABLE dbo.Customers ADD CONSTRAINT CK_Customers_Status CHECK (Status IN ('ACTIVE','SUSPENDED','CLOSED'));
END;
IF NOT EXISTS (SELECT 1 FROM dbo.SchemaVersion WHERE VersionNo = 2) INSERT dbo.SchemaVersion(VersionNo) VALUES (2);
GO

