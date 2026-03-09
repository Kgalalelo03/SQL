Use AdventureWorks2025;

SELECT TOP 5 *
FROM Sales.SalesOrderHeader
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Sales.SalesOrderHeader
    GROUP BY CustomerID
    HAVING SUM(TotalDue) > 70000
)
ORDER BY OrderDate DESC;
