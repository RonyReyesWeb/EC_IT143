/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s4_rr
PURPOSE: Fun with Triggers - Step 4: Create an after-update trigger (last modified date)

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 4 of the method: create an AFTER UPDATE trigger.
A trigger runs automatically in response to an action on the table (here: UPDATE).
The inserted table holds the new version of the rows that were updated.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

DROP TRIGGER IF EXISTS dbo.trg_w3_schools_customers_last_mod;
GO

CREATE TRIGGER dbo.trg_w3_schools_customers_last_mod
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
/*****************************************************************************************************************
NAME:    dbo.trg_w3_schools_customers_last_mod
PURPOSE: Keep track of when a customer record was last modified

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this trigger for EC IT143

NOTES:
Adapted from https://www.mssqltips.com/sqlservertip/2322/mimic-timestamp-behavior-of-other-database-platforms-to-store-last-modified-date/
******************************************************************************************************************/
BEGIN
    SET NOCOUNT ON;

    -- Set the date only on the rows that were just updated
    UPDATE t
       SET t.last_modified_date = GETDATE()
      FROM dbo.t_w3_schools_customers AS t
           JOIN inserted AS i ON i.CustomerID = t.CustomerID;
END;
GO
