SELECT 'DimCustomer' AS TableName, COUNT(*) AS TotalRows
FROM dbo.DimCustomer
UNION ALL
SELECT 'DimDate', COUNT(*)
FROM dbo.DimDate
UNION ALL
SELECT 'DimEmployee', COUNT(*)
FROM dbo.DimEmployee
UNION ALL
SELECT 'DimProduct', COUNT(*)
FROM dbo.DimProduct
UNION ALL
SELECT 'DimStore', COUNT(*)
FROM dbo.DimStore
UNION ALL
SELECT 'FactOnlineSales', COUNT(*)
FROM dbo.FactOnlineSales;