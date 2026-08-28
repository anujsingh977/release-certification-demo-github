USE ReleaseDemo;
SELECT COUNT(*) AS CustomerCount FROM dbo.Customers;
SELECT COUNT(*) AS OrderCount FROM dbo.Orders;
SELECT MAX(VersionNo) AS CurrentSchemaVersion FROM dbo.SchemaVersion;
SELECT COUNT(*) AS OrphanOrders FROM dbo.Orders o LEFT JOIN dbo.Customers c ON c.CustomerId=o.CustomerId WHERE c.CustomerId IS NULL;
GO

