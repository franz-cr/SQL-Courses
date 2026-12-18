/* 
Multiline Comment
*/

-- Single line comment
select top(15) *
from [HumanResources].[Employee]
--where SalariedFlag = 0
where [CurrentFlag] = 1