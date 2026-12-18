/*Combining fields from different tables with JOIN*/

SELECT 
       B.FirstName
      ,B.LastName
      ,B.PersonType
      ,A.[TerritoryID]
      ,A.[SalesQuota]
      ,A.[Bonus]
      ,A.[CommissionPct]
      ,A.[SalesYTD]
      ,A.[SalesLastYear]

  FROM [AdventureWorks2025].[Sales].[SalesPerson] A
      JOIN [AdventureWorks2025].[Person].[Person] B
      ON A.BusinessEntityID = B.BusinessEntityID
