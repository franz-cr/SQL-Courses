/*UNION-ing similar data from different tables*/

SELECT 
	  [Order Type] = 'Customer Order',
	  [Order ID] = [SalesOrderID],
      [OrderDate],
	TotalDue

FROM [AdventureWorks2025].[Sales].[SalesOrderHeader]

WHERE YEAR([OrderDate]) = 2023

UNION

SELECT
	   [Order Type] = 'Vendor Order',
	   [Order ID] = [PurchaseOrderID],
       [OrderDate],
	TotalDue

FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderHeader]

WHERE YEAR([OrderDate]) = 2023
-- Returns 4,082 rows

/*UNION vs. UNION ALL*/


--UNION (no duplicates)
SELECT 
      [OrderDate]

FROM [AdventureWorks2025].[Sales].[SalesOrderHeader]

WHERE YEAR([OrderDate]) = 2023

UNION

SELECT
       [OrderDate]
	TotalDue

FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderHeader]

WHERE YEAR([OrderDate]) = 2023
-- Returns 365 rows, 1 row per day of the year


--UNION ALL (allows duplicates)
SELECT 
      [OrderDate]

FROM [AdventureWorks2025].[Sales].[SalesOrderHeader]

WHERE YEAR([OrderDate]) = 2023

UNION ALL

SELECT
       [OrderDate]
	TotalDue

FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderHeader]

WHERE YEAR([OrderDate]) = 2023
-- Returns 4,082 rows

