SELECT *
FROM [Sales].[SalesOrderHeader]
--LIMIT 20;

SELECT *
FROM [Sales].[SalesPerson]

SELECT --*
	P.BusinessEntityID,
	P.SalesQuota,
	P.SalesYTD,
	S.SalesPersonID,
	S.SalesOrderID,
	S.OrderDate
FROM [Sales].[SalesPerson] AS P
	LEFT JOIN [Sales].[SalesOrderHeader] AS S
		ON P.BusinessEntityID = S.SalesPersonID
WHERE YEAR(S.OrderDate) = 2022
ORDER BY 1;