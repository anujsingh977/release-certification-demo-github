USE ReleaseDemo;
GO
-- RC rollback candidate: verify all dependencies are removed before dropping the column.
IF COL_LENGTH('dbo.Orders', 'ExternalReference') IS NOT NULL
  ALTER TABLE dbo.Orders DROP COLUMN ExternalReference;
DELETE FROM dbo.SchemaVersion WHERE VersionNo = 3;
GO

