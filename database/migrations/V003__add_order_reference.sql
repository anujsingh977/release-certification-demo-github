USE ReleaseDemo;
GO
IF COL_LENGTH('dbo.Orders', 'ExternalReference') IS NULL
BEGIN
  ALTER TABLE dbo.Orders ADD ExternalReference varchar(50) NULL;
  CREATE UNIQUE INDEX UX_Orders_ExternalReference ON dbo.Orders(ExternalReference) WHERE ExternalReference IS NOT NULL;
END;
IF NOT EXISTS (SELECT 1 FROM dbo.SchemaVersion WHERE VersionNo = 3) INSERT dbo.SchemaVersion(VersionNo) VALUES (3);
GO

