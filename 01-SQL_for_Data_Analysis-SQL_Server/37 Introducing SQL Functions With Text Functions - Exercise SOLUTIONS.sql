/*
Exercise 1:

Select the following columns (all rows) from the "Sales.CreditCard" table:

 - CardNumber
 - Last Four Digits - a derived column with just the last four digits of the credit card number
*/

SELECT 
        [CardNumber]
	   ,[Last Four Digits] = RIGHT([CardNumber], 4)

FROM [AdventureWorks2025].[Sales].[CreditCard]


/*
Exercise 2:

Select the following columns (all rows) from the "Production.ProductReview" table:

 - ReviewerName
 - Comments
 - Cleaned Comments - a derived column in which all commas from the "Comments" field have been replaced with empty strings
*/

SELECT 
       [ReviewerName]
      ,[Comments]
      ,[Cleaned Comments] = REPLACE([Comments], ',','')

FROM [AdventureWorks2025].[Production].[ProductReview]

/*
Exercise 3:

Select the "FirstName" and "LastName" columns from the "Person.Person" table. 
Only include rows where the length of the last name is greater than or equal to 10 characters.
*/

SELECT 
		[FirstName]
       ,[LastName]

FROM [AdventureWorks2025].[Person].[Person]

WHERE LEN([LastName]) >= 10

-- Using the character length to pull the are code correctly
-- For these numbers '1 (11) 500 555-0110' the LEFT is pulling wrong data
SELECT [PhoneNumber]
      ,[Area Code] = LEFT([PhoneNumber],3)
      ,[Phone Characters Length] = LEN([PhoneNumber])

FROM [AdventureWorks2025].[Person].[PersonPhone]

WHERE LEN([PhoneNumber]) = 12



/*
Bonus:

Sort the output of Exercise 3 by the length of the last name in descending order. 
HINT - you can re-use the expression in your WHERE clause in your ORDER BY, even though it isn't included in the SELECT list!
*/

SELECT 
		[FirstName]
       ,[LastName]

FROM [AdventureWorks2025].[Person].[Person]

WHERE LEN([LastName]) >= 10

ORDER BY LEN([LastName]) DESC