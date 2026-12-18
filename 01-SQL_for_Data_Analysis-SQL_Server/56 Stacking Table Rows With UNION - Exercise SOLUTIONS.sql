/*
Exercise 1:

Write a query that selects all rows from the "Purchasing.PurchaseOrderDetail" table 
where the line total is greater than $10,000. Include the following columns in your output:

 - PurchaseOrderID
 - PurchaseOrderDetailID
 - OrderQty
 - LineTotal
*/
SELECT [PurchaseOrderID]
      ,[PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]

  FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

  WHERE LineTotal > 10000

-- Solution provided
SELECT [PurchaseOrderID]
      ,[PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

WHERE [LineTotal] > 10000


/*
Exercise 2:

Write a similar query that selects all rows from the "Sales.SalesOrderDetail" table where 
the line total is greater than $10,000. Include the following columns in your output:

 - SalesOrderID
 - SalesOrderDetailID
 - OrderQty
 - LineTotal
*/
SELECT
    [SalesOrderID]
    ,[SalesOrderDetailID]
    ,[OrderQty]
    ,[LineTotal]

FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

WHERE [LineTotal] > 10000

-- Solution provided
SELECT [SalesOrderID]
      ,[SalesOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

WHERE [LineTotal] > 10000


/*
Exercise 3:

Combine the rows from your Exercise 1 and Exercise 2 queries by "stacking" them vertically. 
Make sure the similar fields from each table align. 
Alias the first two columns as "OrderID" and "OrderDetailID", respectively.
*/
SELECT [Order ID] = [PurchaseOrderID]
      ,[Order Detail] = [PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]

  FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

  WHERE LineTotal > 10000

UNION

  SELECT
    [SalesOrderID]
    ,[SalesOrderDetailID]
    ,[OrderQty]
    ,[LineTotal]

FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

WHERE [LineTotal] > 10000

-- Solution provided
SELECT [OrderID] = [PurchaseOrderID]
      ,[OrderDetailID] = [PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

WHERE [LineTotal] > 10000

UNION

SELECT [SalesOrderID]
      ,[SalesOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

WHERE [LineTotal] > 10000


/*
Exercise 4:

Add the following derived fields to your query; 
remember , you'll need to add them to both components of your query.
Sort the output of your query by line total in descending order.

 - "RunDate" - displays the current date
 - "OrderType" - this should display the string "Purchase" for purchase orders, 
	and "Sale" for sales orders.
*/

SELECT [Order ID] = [PurchaseOrderID]
      ,[Order Type] = 'Purchase'
      ,[Order Detail] = [PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
      ,[Run Date] = CURRENT_DATE

  FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

  WHERE LineTotal > 10000

UNION

  SELECT
    [SalesOrderID]
    ,[Order Type] = 'Sale'
    ,[SalesOrderDetailID]
    ,[OrderQty]
    ,[LineTotal]
    ,[Run Date] = CURRENT_DATE

    FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

    WHERE [LineTotal] > 10000

  ORDER BY 5 DESC

-- Solution provided
SELECT [OrderID] = [PurchaseOrderID]
      ,[OrderDetailID] = [PurchaseOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
	  ,[RunDate] = GETDATE()
	  ,[OrderType] = 'Purchase'
FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail]

WHERE [LineTotal] > 10000

UNION

SELECT [SalesOrderID]
      ,[SalesOrderDetailID]
      ,[OrderQty]
      ,[LineTotal]
	  ,[RunDate] = GETDATE()
	  ,[OrderType] = 'Sale'
FROM [AdventureWorks2025].[Sales].[SalesOrderDetail]

WHERE [LineTotal] > 10000

ORDER BY 4 DESC