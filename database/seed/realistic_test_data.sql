USE ReleaseDemo;
GO
INSERT dbo.Customers(CustomerId, CustomerName) VALUES
('C1001','Himalayan Retail Demo'),('C1002','Everest Wholesale Demo'),('C1003','Synthetic Suspended Client');

;WITH Numbers AS (
  SELECT TOP (2500) ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n FROM sys.all_objects a CROSS JOIN sys.all_objects b
)
INSERT dbo.Orders(OrderId, CustomerId, Symbol, Quantity)
SELECT CONCAT('O', FORMAT(n, '00000')), CASE WHEN n % 3 = 0 THEN 'C1003' WHEN n % 2 = 0 THEN 'C1002' ELSE 'C1001' END,
       CASE WHEN n % 2 = 0 THEN 'DEMOA' ELSE 'DEMOB' END, (n % 100) + 1
FROM Numbers;
GO

