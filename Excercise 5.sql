-- Step 1: Create the initial procedure
CREATE OR ALTER PROCEDURE dbo.GetPersonNames
    @FirstNameFilter NVARCHAR(50)
AS
BEGIN
    SELECT FirstName, LastName
    FROM Person.Person
    WHERE FirstName LIKE '%' + @FirstNameFilter + '%'
    ORDER BY FirstName, LastName;  -- optional for nicer output
END;
GO

-- Test it
EXEC dbo.GetPersonNames 'A';   -- should return names containing 'A'
GO

-- Step 2: Alter it to add default value (empty string = return all)
CREATE OR ALTER PROCEDURE dbo.GetPersonNames
    @FirstNameFilter NVARCHAR(50) = ''   -- default = empty → all records
AS
BEGIN
    SELECT FirstName, LastName
    FROM Person.Person
    WHERE FirstName LIKE '%' + @FirstNameFilter + '%'
    ORDER BY FirstName, LastName;
END;
GO

-- Test with default
EXEC dbo.GetPersonNames;          -- returns all people
EXEC dbo.GetPersonNames 'John';   -- filters to contain 'John'
GO