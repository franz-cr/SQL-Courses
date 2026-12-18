--Sum of line totals, grouped by ProductID AND OrderQty, in an aggregate query
SELECT
	ProductID,
	OrderQty,
	LineTotal = SUM(LineTotal)
FROM AdventureWorks2025.Sales.SalesOrderDetail
GROUP BY
	ProductID,
	OrderQty
ORDER BY 1,2 DESC

--Sum of line totals via OVER with PARTITION BY
SELECT
	ProductID,
	SalesOrderID,
	SalesOrderDetailID,
	OrderQty,
	UnitPrice,
	UnitPriceDiscount,
	LineTotal,
	ProductIDLineTotal = SUM(LineTotal) OVER(PARTITION BY ProductID, OrderQty)
FROM AdventureWorks2025.Sales.SalesOrderDetail
ORDER BY ProductID, OrderQty DESC
-- Run both queries simultaneously and compare the product ID 707 and Order Qty 24.
-- Line total is 743.11 but there are 2 rows in the second query.

