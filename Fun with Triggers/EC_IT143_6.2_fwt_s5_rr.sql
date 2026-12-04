/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s5_rr
PURPOSE: Fun with Triggers - Step 5: Test results to see if they are as expected

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 5 of the method: update a row and check that last_modified_date was filled by the trigger.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Before: last_modified_date is NULL
SELECT t.CustomerID, t.ContactName, t.City, t.last_modified_date
  FROM dbo.t_w3_schools_customers AS t
 WHERE t.CustomerID = 1;

-- Update one row
UPDATE dbo.t_w3_schools_customers
   SET City = 'Berlin'
 WHERE CustomerID = 1;

-- After: last_modified_date now has the current date and time
SELECT t.CustomerID, t.ContactName, t.City, t.last_modified_date
  FROM dbo.t_w3_schools_customers AS t
 WHERE t.CustomerID = 1;
