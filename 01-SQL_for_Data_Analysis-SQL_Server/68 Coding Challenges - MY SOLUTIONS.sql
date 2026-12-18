/***** CHALLENGE #1 *****

Instructions:
    Create a query with the following columns:
    1. PurchaseOrderID, from Purchasing.PurchaseOrderDetail
    2. PurchaseOrderDetailID, from Purchasing.PurchaseOrderDetail
    3. OrderQty, from Purchasing.PurchaseOrderDetail
    4. UnitPrice, from Purchasing.PurchaseOrderDetail
    5. LineTotal, from Purchasing.PurchaseOrderDetail
    6. OrderDate, from Purchasing.PurchaseOrderHeader
    7.  A derived column, aliased as “OrderSizeCategory”, calculated via CASE logic as follows:
	    - When OrderQty > 500, the logic should return “Large”
	    - When OrderQty > 50 but <= 500, the logic should return “Medium”
	    - Otherwise, the logic should return “Small”
    8.  The “Name” field from Production.Product, aliased as “ProductName”
    9.  The “Name” field from Production.ProductSubcategory, aliased as “Subcategory”; 
        if this value is NULL, return the string “None” instead
    10. The “Name” field from Production.ProductCategory, aliased as “Category”; 
        if this value is NULL, return the string “None” instead
    
    Only return rows where the order date occurred in December of ANY year. The
    MONTH function should provide a helpful shortcut here.

NOTE: While I’ll leave the exact details up to you, I’ve included a few pointers
below on getting your joins to work correctly:
    1.  Every line item from Purchasing.PurchaseOrderDetail should have a corresponding
        order ID in Purchasing.PurchaseOrderHeader, so these tables can be joined such
        that a match is required on both sides of the join.
    2.  You can join Production.Product to Purchasing.PurchaseOrderDetail. Every line
        item in Purchasing.PurchaseOrderDetail should tie back to a product ID in 
        Production.Product, so these tables can also be joined in such a way that a 
        match is required in both sides of the join.
    3.  Try joining Production.ProductSubcategory to the Production.Product table. 
        Not every product will have a subcategory, and we still want to see those
        that don’t, so keep that in mind when deciding what kind of join to use.
    4.  Finally, join Production.ProductCategory to Production.ProductSubcategory. 
        Again, not every product will have a category, but we still want to see those 
        records in our output, so choose your join type accordingly.
*/

SELECT TOP (100) 
     A.[PurchaseOrderID]
    ,A.[PurchaseOrderDetailID]
    ,A.[OrderQty]
    ,A.[UnitPrice]
    ,A.[LineTotal]
    ,[OrderDate] = FORMAT(B.[OrderDate],'dd/MM/yyyy')
    ,[OrderSizeCategory] = 
	    CASE
		    WHEN A.[OrderQty] > 500 THEN 'Large'
		    WHEN A.[OrderQty] > 50 THEN 'Medium'
		    ELSE 'Small'
	    END
    ,[ProductName] = ISNULL(C.[Name], 'None')
    ,[Subcategory] = ISNULL(D.[Name], 'None')
    ,[Category] = ISNULL(E.[Name], 'None')
FROM [AdventureWorks2025].[Purchasing].[PurchaseOrderDetail] A
    INNER JOIN [AdventureWorks2025].[Purchasing].[PurchaseOrderHeader] B
        ON A.[PurchaseOrderID] = B.[PurchaseOrderID]
    INNER JOIN [AdventureWorks2025].[Production].[Product] C
        ON A.[ProductID] = C.[ProductID]
    LEFT JOIN [AdventureWorks2025].[Production].[ProductSubcategory] D
        ON C.[ProductSubcategoryID] = D.[ProductSubcategoryID]
    LEFT JOIN [AdventureWorks2025].[Production].[ProductCategory] E
        ON D.[ProductCategoryID] = E.[ProductCategoryID]
WHERE FORMAT(B.[OrderDate],'MM') = '12'

/*
SELECT TOP (100) 
    [ProductName] = ISNULL(C.[Name], 'None')
    ,[Subcategory] = ISNULL(D.[Name], 'None')
--    ,[Category] = ISNULL(E.[Name], 'None')
FROM [AdventureWorks2025].[Production].[Product] C
    LEFT JOIN [AdventureWorks2025].[Production].[ProductSubcategory] D
        ON C.[ProductSubcategoryID] = D.[ProductSubcategoryID]
--    RIGHT JOIN [AdventureWorks2025].[Production].[ProductCategory] E
--        ON D.[ProductCategoryID] = D.[ProductCategoryID]
--WHERE FORMAT(B.[OrderDate],'MM') = '12'
-- D.[Name] IS NULL 
--    OR E.[Name] IS NULL
*/

/***** CHALLENGE #2 *****

Instructions:
    The Sales data in our AdventureWorks database is structured almost identically
    to our Purchasing data. It is so similar, in fact, that we can actually align
    columns from several of the Sales and Purchasing tables to create a unified
    dataset in which some rows pertain to Sales, and some to Purchasing. Note that
    we are talking about combining data by columns rather than by rows here – think
    UNION.
    So with that said, your second challenge is to enhance your query from Challenge 1 
    by “stacking” it with the corresponding Sales data. That may seem daunting, but it 
    is actually WAY easier than it sounds! It turns out that our two Purchasing tables 
    from the Exercise 1 query map to an equivalent Sales table:
    • Purchasing.PurchaseOrderDetail maps to Sales.SalesOrderDetail
    • Purchasing.PurchaseOrderHeader maps to Sales.SalesOrderHeader
    Further, the joins to the product tables work just the same.
    So your steps will be:
    1. Write an equivalent query to the one you wrote for Exercise 1, except that it 
        pulls data for sales orders rather than purchasing orders.
    2. “Stack” this query with your query from Exercise 1 by aligning the queries’ 
        respective columns.
    3. Alias the two “ID” fields in your query as “OrderID” and “OrderDetailID”, 
        respectively. This way ,the field names do not specifically pertain to purchases or sales.
    4. Add a string literal column called “OrderType” to both pieces of your query, 
        that outputs a string denoting whether a given row has sales data or purchasing data. 
        It should return “Sale” for the sales data rows, and “Purchase” for the purchasing data rows.
    5. Sort the output of your query by order date, in descending order.
*/

SELECT TOP(5) *
FROM [Sales].[SalesOrderDetail];

SELECT TOP(5) *
FROM [Purchasing].[PurchaseOrderDetail];

SELECT TOP(5) *
FROM [Sales].[SalesOrderHeader];

SELECT TOP(5) *
FROM [Purchasing].[PurchaseOrderHeader];

SELECT TOP (10) 
     A.[SalesOrderID]
    ,A.[SalesOrderDetailID]
    ,A.[OrderQty]
    ,A.[UnitPrice]
    ,A.[LineTotal]
    /*,[OrderDate] = FORMAT(B.[OrderDate],'dd/MM/yyyy')
    ,[OrderSizeCategory] = 
	    CASE
		    WHEN A.[OrderQty] > 500 THEN 'Large'
		    WHEN A.[OrderQty] > 50 THEN 'Medium'
		    ELSE 'Small'
	    END
    ,[ProductName] = ISNULL(C.[Name], 'None')
    ,[Subcategory] = ISNULL(D.[Name], 'None')
    ,[Category] = ISNULL(E.[Name], 'None')*/
FROM [AdventureWorks2025].[Sales].[SalesOrderDetail] A
/*    INNER JOIN [AdventureWorks2025].[Purchasing].[PurchaseOrderHeader] B
        ON A.[PurchaseOrderID] = B.[PurchaseOrderID]
    INNER JOIN [AdventureWorks2025].[Production].[Product] C
        ON A.[ProductID] = C.[ProductID]
    LEFT JOIN [AdventureWorks2025].[Production].[ProductSubcategory] D
        ON C.[ProductSubcategoryID] = D.[ProductSubcategoryID]
    LEFT JOIN [AdventureWorks2025].[Production].[ProductCategory] E
        ON D.[ProductCategoryID] = E.[ProductCategoryID]
WHERE FORMAT(B.[OrderDate],'MM') = '12'
*/