/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s3_rr
PURPOSE: Fun with Functions - Step 3: Create an ad hoc SQL query

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 3 of the method: first query, focused on step 1 of my answer (find the first space).

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q1: How do I extract the first name from the contact name?
-- A1: Find the first space, then take everything to the left of it.

-- Look at the data and find the position of the first space
SELECT t.ContactName
     , CHARINDEX(' ', t.ContactName) AS first_space_position
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.ContactName;
