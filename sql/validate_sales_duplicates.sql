-- Validate uniqueness of online sales transaction keys

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OnlineSalesKey) AS UniqueSalesKeys,
    COUNT(*) - COUNT(DISTINCT OnlineSalesKey) AS DuplicateRows
FROM dbo.FactOnlineSales;