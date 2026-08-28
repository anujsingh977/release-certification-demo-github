USE ReleaseDemo;
SELECT MAX(VersionNo) AS CurrentSchemaVersion FROM dbo.SchemaVersion;
SELECT COL_LENGTH('dbo.Customers','Status') AS CustomerStatusColumn;
SELECT COL_LENGTH('dbo.Orders','ExternalReference') AS ExternalReferenceColumn;
GO

