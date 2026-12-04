/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s4_rr
PURPOSE: Fun with Functions - Step 4: Research and test a solution

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 4 of the method: research and test.
Source: https://stackoverflow.com/questions/24199072/split-firstname-and-lastname-but-only-on-first-space
Source: https://learn.microsoft.com/en-us/sql/t-sql/functions/charindex-transact-sql

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q1: How do I extract the first name from the contact name?
-- A1: LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1)
--     Adding a space at the end means a name without a space still works (the whole name is returned).

SELECT t.ContactName
     , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.ContactName;
