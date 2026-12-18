/*
Exercise  1:

Write a query that combines the "FirstName" and "LastName" columns from the "Person.Person" table, 
with the "EmailAddress" column from the "Person.EmailAddress" table. 
HINT - these tables have the "BusinessEntityID" field in common.
*/

-- My solution
SELECT P.[FirstName], P.[LastName], E.[EmailAddress], FORMAT(E.[ModifiedDate],'yyyyMMdd')

FROM [AdventureWorks2025].[Person].[Person] P
	JOIN [AdventureWorks2025].[Person].[EmailAddress] E
	ON P.[BusinessEntityID] = E.[BusinessEntityID]

-- Suggested Solution
SELECT 
       A.[FirstName]
      ,A.[LastName]
	  ,B.[EmailAddress]
FROM [AdventureWorks2025].[Person].[Person] A
JOIN [AdventureWorks2025].[Person].[EmailAddress] B
	ON A.BusinessEntityID = B.BusinessEntityID

/*
Exercise 2:

Write a query that combines the "Name" and "ListPrice" columns from the "Production.Product" table, 
with the "ReviewerName" and "Comments" columns from the "Production.ProductReview" table. 
HINT - these tables have the "ProductID" field in common.
*/
-- My solution
SELECT -- *
	P.[Name], P.[ListPrice], R.[ReviewerName], R.[Comments]

FROM [AdventureWorks2025].[Production].[Product] P
	JOIN [AdventureWorks2025].[Production].[ProductReview] R
	ON P.[ProductID] = R.[ProductID]

-- Suggested Solution
SELECT
       A.[Name]
      ,A.[ListPrice]
	  ,B.[ReviewerName]
	  ,B.[Comments]

FROM [AdventureWorks2025].[Production].[Product] A
JOIN [AdventureWorks2025].[Production].[ProductReview] B
	ON A.ProductID = B.ProductID