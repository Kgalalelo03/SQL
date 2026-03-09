
CREATE FUNCTION dbo.ufn_OrderCurrency
(
    @SalesOrderID INT,
    @CurrencyCode NCHAR(3),
    @RateDate DATE
)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        sod.ProductID,
        sod.OrderQty,
        sod.UnitPrice,
        sod.UnitPrice * cr.EndOfDayRate AS ConvertedPrice
    FROM Sales.SalesOrderDetail sod
    JOIN Sales.CurrencyRate cr 
        ON cr.ToCurrencyCode = @CurrencyCode
    WHERE sod.SalesOrderID = @SalesOrderID
      AND cr.CurrencyRateDate = @RateDate
);
