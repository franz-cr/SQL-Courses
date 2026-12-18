/*
Exercise 1:

Write a query against the Sales.SalesPerson table that includes the following fields:
	• BusinessEntityID
	• SalesQuota
		o This field should be formatted as currency (specifying culture/locale is optional).
	• Bonus
		o This field should be formatted as currency (specifying culture/locale is optional).
	• CommissionPct
		o This field should be formatted as a percentage.

Your query output should include all records from the SalesPerson table – no need for a WHERE clause in this exercise.
*/
-- My solution
SELECT 
	[BusinessEntityID]
	,FORMAT([SalesQuota],'c')
	,FORMAT([Bonus],'C')
	,FORMAT([CommissionPct],'P')

FROM [Sales].[SalesPerson]

WHERE  [SalesQuota] IS NOT NULL

-- Suggested Solution
SELECT 
	BusinessEntityID,
	SalesQuota = FORMAT(SalesQuota, 'c'),
	Bonus = FORMAT(Bonus, 'c'),
	CommissionPct = FORMAT(CommissionPct, 'p')

FROM AdventureWorks2025.Sales.SalesPerson



/*
Exercise 2:

Write a query against the Purchasing.PurchaseOrderHeader table that includes the following fields:
	• OrderYearMonth
		o This field should be a reformatted version of the “OrderDate” field, in which the date values are converted to strings consisting of the 4 digit year, a hyphen, and the 2 digit month. For example, the date “2013-04-20” would be converted to the string “2012-04”.
	• TaxAmt
		o This field should be formatted as currency (specifying culture/locale is optional).
	• Freight
		o This field should be formatted as currency (specifying culture/locale is optional).
	• TotalDue
		o This field should be formatted as currency (specifying culture/locale is optional).

Your query output should only include records from the PurchaseOrderHeader table where the order date was in 2013.

*/
-- My solution
SELECT 
	[Order Year Month] = FORMAT([OrderDate],'yyyy-MM')
	,FORMAT([TaxAmt],'c')
	,FORMAT([Freight],'c')
	,FORMAT([TotalDue],'c')

FROM [Purchasing].[PurchaseOrderHeader]

WHERE FORMAT([OrderDate],'yyyy') = '2023'

-- Suggested Solution
SELECT 
	 OrderYearMonth = FORMAT(OrderDate, 'yyyy - MM')
	,TaxAmt = FORMAT(TaxAmt, 'c')
    ,Freight = FORMAT(Freight, 'c')
    ,TotalDue = FORMAT(TotalDue, 'c')

FROM AdventureWorks2025.Purchasing.PurchaseOrderHeader

WHERE YEAR(OrderDate) = 2013