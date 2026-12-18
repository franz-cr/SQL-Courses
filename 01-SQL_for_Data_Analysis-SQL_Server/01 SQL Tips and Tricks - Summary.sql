-- Display data in the query window:
-- 1) No text selected then the 2 queries execute in the window.
-- 2) Only 1 query selected then only 1 query execute in the window

select top(15)
	*
from [AdventureWorks2025].HumanResources.Employee

select top(15)
	*
from [AdventureWorks2025].HumanResources.Department

--Select all columns AND rows from the “Sales.Customer” table.

SELECT
*
FROM [AdventureWorks2025].[Sales].[Customer]

--Select all columns and the top 100 rows from the “Production.Product” table.

SELECT TOP (1000) 
*
FROM [AdventureWorks2025].[Production].[Product]

-- Autocomplete: Type a letter, scroll to the list of options in the list and + 'TAB' selects it.

