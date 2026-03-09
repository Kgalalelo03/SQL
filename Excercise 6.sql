-- Step 1: Create the initial trigger
CREATE OR ALTER TRIGGER Production.trg_Product_ListPriceUpdate
ON Production.Product
AFTER UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        INNER JOIN deleted d ON i.ProductID = d.ProductID
        WHERE i.ListPrice > d.ListPrice * 1.15
    )
    BEGIN
        RAISERROR('ListPrice cannot be increased by more than 15% in a single update.', 16, 1);
        ROLLBACK TRANSACTION;
    END;
END;
GO

-- Step 2: Alter the trigger to check only when ListPrice is actually updated
CREATE OR ALTER TRIGGER Production.trg_Product_ListPriceUpdate
ON Production.Product
AFTER UPDATE
AS
BEGIN
    IF UPDATE(ListPrice)  -- only run logic if ListPrice column was touched
    BEGIN
        IF EXISTS (
            SELECT 1
            FROM inserted i
            INNER JOIN deleted d ON i.ProductID = d.ProductID
            WHERE i.ListPrice > d.ListPrice * 1.15
        )
        BEGIN
            RAISERROR('ListPrice cannot be increased by more than 15% in a single update.', 16, 1);
            ROLLBACK TRANSACTION;
        END;
    END;
END;
GO