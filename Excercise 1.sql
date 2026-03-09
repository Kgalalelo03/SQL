Use AdventureWorks2025;

-- a
SELECT COUNT(*) AS NumberOfRecords
FROM Sales.SalesPerson;

-- b
SELECT FirstName, LastName
FROM Person.Person
WHERE FirstName LIKE 'B%';

-- c
SELECT p.FirstName, p.LastName
FROM Person.Person p
INNER JOIN HumanResources.Employee e ON p.BusinessEntityID = e.BusinessEntityID
WHERE e.JobTitle IN ('Design Engineer', 'Tool Designer', 'Marketing Assistant');

-- d
SELECT TOP 1 Name, Color
FROM Production.Product
WHERE Weight IS NOT NULL
ORDER BY Weight DESC;

-- e
SELECT Description, ISNULL(MaxQty, 0.00) AS MaxQty
FROM Sales.SpecialOffer;

-- f
SELECT AVG(AverageRate) AS OverallAverage
FROM Sales.CurrencyRate
WHERE FromCurrencyCode = 'USD'
  AND ToCurrencyCode = 'GBP'
  AND YEAR(CurrencyRateDate) = 2005;

-- g
SELECT 
    ROW_NUMBER() OVER (ORDER BY FirstName) AS RowNum,
    FirstName,
    LastName
FROM Person.Person
WHERE FirstName LIKE '%ss%';

-- h, i
SELECT BusinessEntityID,
       CommissionPct,
       CASE 
           WHEN CommissionPct = 0 THEN 'Band 0'
           WHEN CommissionPct > 0 AND CommissionPct <= 0.01 THEN 'Band 1'
           WHEN CommissionPct > 0.01 AND CommissionPct <= 0.015 THEN 'Band 2'
           ELSE 'Band 3'
       END AS [Commission Band]
FROM Sales.SalesPerson;

-- j
EXEC uspGetEmployeeManagers @BusinessEntityID = 2;

-- k
SELECT TOP 1 ProductID, dbo.ufnGetStock(ProductID) AS StockLevel
FROM Production.Product
ORDER BY dbo.ufnGetStock(ProductID) DESC;

