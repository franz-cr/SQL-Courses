--Formatting percentages:

SELECT ProductID
      ,Name
      ,StandardCost
      ,ListPrice
	  ,Markup = ListPrice / StandardCost - 1
	  ,EasyMarkup = FORMAT(ListPrice / StandardCost - 1, 'p')

  FROM [AdventureWorks2025].Production.Product

WHERE StandardCost > 0


--Formatting currencies and dates:

SELECT 
	 OrderDate
	,FormattedOrderDate = FORMAT(OrderDate, 'MM/dd/yyyy')
	,TotalDue
	,FormattedTotalDue = FORMAT(TotalDue, 'c', 'en-gb')

FROM [AdventureWorks2025].Sales.SalesOrderHeader

WHERE OrderDate = CAST('04-05-2014' AS DATE)