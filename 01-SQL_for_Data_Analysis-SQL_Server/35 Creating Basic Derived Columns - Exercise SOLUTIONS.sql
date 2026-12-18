/*
Exercise 1:

Select a derived column from the "Person.Person" table - aliased as "Person Title" - 
that consists of the person's first name, followed by a space, followed by their last name, 
followed by a hyphen (-), followed by the person type.
*/

SELECT
      [Person Title] = [FirstName] + ' ' + [LastName] + '-' + [PersonType]


FROM [AdventureWorks2025].[Person].[Person]


/*
Exercise 2:

Select all rows from the "HumanResources.Employee" table where "SalariedFlag" = 0. 
Include the following columns in your output:

 - BusinessEntityID
 - VacationHours
 - SickLeaveHours
 - Total Time Off - This is a derived column you will calculate by adding vacation hours and sick leave hours
*/

SELECT [BusinessEntityID]
      ,[VacationHours]
      ,[SickLeaveHours]
	  ,[Total Time Off] = [VacationHours] + [SickLeaveHours]

FROM [AdventureWorks2025].[HumanResources].[Employee]

WHERE [SalariedFlag] = 0

ORDER BY [Total Time Off]


/*
Exercise 3:

Select all rows from the "HumanResources.EmployeePayHistory" table where "SalariedFlag" = 0. 
Include the following columns in your output:

 - BusinessEntityID
 - Rate
 - Amount Per Paycheck - This is a derived column you will calculate - assuming a 40 hour work week - using the employee pay rate from the "Rate" column, and pay frequency from the "PayFrequency" column.
*/

SELECT [BusinessEntityID]
      ,[Rate]
	  ,[Amount Per Paycheck] = ([Rate] * 40) * [PayFrequency]

FROM [AdventureWorks2025].[HumanResources].[EmployeePayHistory]

ORDER BY [Amount Per Paycheck] DESC


/*
Bonus:

Modify your query from Exercise 2 by adding a new derived column called "Total Days Off". 
This column should build on our math for "Total Time Off" by factoring in an assumed 8 hour workday. 
HINT - remember how to keep SQL from performing "integer division" by dividing by a decimal!
*/

SELECT [BusinessEntityID]
      ,[VacationHours]
      ,[SickLeaveHours]
	  ,[Total Time Off] = [VacationHours] + [SickLeaveHours]
	  ,[Total Days Off] = ([VacationHours] + [SickLeaveHours]) / 8.0

FROM [AdventureWorks2025].[HumanResources].[Employee]

WHERE [SalariedFlag] = 0

ORDER BY [Total Time Off]

/*
Calculations of integers outputting decimals:

SQL returns an integer when dividing 2 integers, which might be insufficient since
1/3 = 0.333, but SQL will return 0.
HINT - remember how to keep SQL from performing "integer division" by multiplying by a decimal!
Use 1.0 on one of the sides of the expression, remeber to use "()".
*/

SELECT [ProductID]
      ,[Name]
      ,[ProductNumber]
      ,[SafetyStockLevel]
      ,[ReorderPoint]
      ,[Opt. 1: SSL / RP] = [ReorderPoint] / [SafetyStockLevel]
      ,[Opt. 2: SSL / RP] = [ReorderPoint] / (1.0 * [SafetyStockLevel])
  FROM [AdventureWorks2025].[Production].[Product]