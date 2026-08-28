USE ReleaseDemo;
GO
UPDATE dbo.Orders SET ExternalReference = CONCAT('SAP-', OrderId);
-- Synthetic reconciliation defect: simulate 12 rows for which the external reference was not populated.
UPDATE dbo.Orders SET ExternalReference = NULL WHERE OrderId IN ('O00001','O00002','O00003','O00004','O00005','O00006','O00007','O00008','O00009','O00010','O00011','O00012');
GO

