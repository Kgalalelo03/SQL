Use AdventureWorks2025;

-- JOIN
SELECT c.CustomerID
FROM Sales.Customer c
LEFT JOIN Sales.SalesOrderHeader s 
    ON c.CustomerID = s.CustomerID
WHERE s.SalesOrderID IS NULL;

-- Subquery
SELECT CustomerID
FROM Sales.Customer
WHERE CustomerID NOT IN (
    SELECT CustomerID FROM Sales.SalesOrderHeader
);

-- CTE
WITH OrderedCustomers AS (
    SELECT DISTINCT CustomerID
    FROM Sales.SalesOrderHeader
)
SELECT CustomerID
FROM Sales.Customer
WHERE CustomerID NOT IN (SELECT CustomerID FROM OrderedCustomers);

-- EXISTS
SELECT c.CustomerID
FROM Sales.Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM Sales.SalesOrderHeader s
    WHERE s.CustomerID = c.CustomerID
);

