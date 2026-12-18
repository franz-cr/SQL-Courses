/** Queries using WHERE in different ways **
Dealing with NULL
Queries having multiple SQL queries
Running all will display 3 vertically split windows
Selecting 1 queries runs only 1 query
*/
-- WHERE is EQUAL to
select top(15) *
from [Sales].[SalesPerson]
where [SalesQuota] = 250000

-- WHERE is NOT EQUAL to
select top(15) *
from [Sales].[SalesPerson]
where [SalesQuota] != 250000

-- WHERE is NULL
select top(15) *
from [Sales].[SalesPerson]
-- Dealing with 'NULL'
where [SalesQuota] IS NULL