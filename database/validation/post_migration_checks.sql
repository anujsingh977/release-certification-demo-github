USE ReleaseDemo;
SELECT MAX(VersionNo) AS CurrentSchemaVersion FROM dbo.SchemaVersion;
SELECT COUNT(*) AS InvalidCustomerStatuses FROM dbo.Customers WHERE Status NOT IN ('ACTIVE','SUSPENDED','CLOSED');
SELECT COUNT(*) AS MissingExternalReferences FROM dbo.Orders WHERE ExternalReference IS NULL;
SELECT ExternalReference, COUNT(*) AS DuplicateCount FROM dbo.Orders WHERE ExternalReference IS NOT NULL GROUP BY ExternalReference HAVING COUNT(*) > 1;
GO

