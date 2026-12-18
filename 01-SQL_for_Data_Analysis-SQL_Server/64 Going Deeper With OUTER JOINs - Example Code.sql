/*Mixing INNER and OUTER JOINs*/
SELECT
A.[BusinessEntityID],
A.[FirstName],
A.[LastName],
B.[JobTitle],
B.VacationHours,
B.SickLeaveHours,
C.[EmailAddress]

FROM [Person].[Person] A
LEFT OUTER JOIN [HumanResources].[Employee] B
ON A.BusinessEntityID = B.BusinessEntityID
INNER JOIN [Person].[EmailAddress] C
ON A.BusinessEntityID = C.BusinessEntityID

WHERE A.[FirstName] = 'John'


/*Applying criteria to OUTER JOINs*/
SELECT
A.[BusinessEntityID],
A.[FirstName],
A.[LastName],
B.[JobTitle],
B.VacationHours,
B.SickLeaveHours,
C.[EmailAddress]

FROM [Person].[Person] A
LEFT OUTER JOIN [HumanResources].[Employee] B
ON A.BusinessEntityID = B.BusinessEntityID
	AND B.VacationHours > 50
INNER JOIN [Person].[EmailAddress] C
ON A.BusinessEntityID = C.BusinessEntityID

WHERE A.[FirstName] = 'John'
	--AND B.VacationHours > 50
