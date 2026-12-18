/*
Concatenate helps to handle 'NULL's when joining strings.

When using the '+' to join strings and there is a 'NULL' then 
the whole expression returns 'NULL' like in the 'FullNameClassic' column.

The workaround used prior to SQL Server 2017 was like in the 'FullName' column.

Now the 'CONCAT_WS' function manages all these but also joining strings with 
numeric type values. See file 39.
*/

SELECT 
       FirstName
      ,MiddleName
      ,LastName
      ,FullNameClassic = FirstName + ' ' + MiddleName + ' ' + LastName
	  ,FullName = FirstName + ' ' + ISNULL(' ' + MiddleName, '') + LastName
	  ,EasyFullName = CONCAT_WS(' ', FirstName, MiddleName, LastName)

FROM AdventureWorks2025.Person.Person