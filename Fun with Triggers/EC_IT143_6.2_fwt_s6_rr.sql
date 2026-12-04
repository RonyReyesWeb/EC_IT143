/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s6_rr
PURPOSE: Fun with Triggers - Step 6: Ask the next question (last modified by) and repeat the process

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 6 of the method: ask the next question and repeat.
Source: https://learn.microsoft.com/en-us/sql/t-sql/functions/suser-name-transact-sql

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Step 6 / Step 1 again
-- Q2: How do I keep track of who last modified a record? (set "last modified by" to the server user)

-- Step 2 again
-- A2: SUSER_NAME() returns the login name of the person running the statement.
--     I can add it to the same AFTER UPDATE trigger, next to the date.

-- Step 4 again: change the trigger so it sets both columns
DROP TRIGGER IF EXISTS dbo.trg_w3_schools_customers_last_mod;
GO

CREATE TRIGGER dbo.trg_w3_schools_customers_last_mod
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
/*****************************************************************************************************************
NAME:    dbo.trg_w3_schools_customers_last_mod
PURPOSE: Keep track of when and by whom a customer record was last modified

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this trigger for EC IT143 (last modified date)
1.1     11/18/2026   RREYES        2. Added last modified by (SUSER_NAME)
******************************************************************************************************************/
BEGIN
    SET NOCOUNT ON;

    UPDATE t
       SET t.last_modified_date = GETDATE()
         , t.last_modified_by   = SUSER_NAME()
      FROM dbo.t_w3_schools_customers AS t
           JOIN inserted AS i ON i.CustomerID = t.CustomerID;
END;
GO

-- Step 5 again: test
UPDATE dbo.t_w3_schools_customers
   SET City = 'Berlin'
 WHERE CustomerID = 1;

SELECT t.CustomerID, t.ContactName, t.City, t.last_modified_date, t.last_modified_by
  FROM dbo.t_w3_schools_customers AS t
 WHERE t.CustomerID = 1;   -- last_modified_by should show your login, for example LAPTOP-DOJO0JHA\rony1

-- Next question: How do I keep a full history of every change, not only the last one?
