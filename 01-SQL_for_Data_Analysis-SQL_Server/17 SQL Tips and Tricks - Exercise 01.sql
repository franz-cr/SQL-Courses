-- Display data in the query window:
-- 1) No text selected then the 2 queries execute in the window.
-- 2) Only 1 query selected then only 1 query execute in the window

select top(15)
	*
from [AdventureWorks2025].HumanResources.Employee

select top(15)
	*
from [AdventureWorks2025].HumanResources.Department