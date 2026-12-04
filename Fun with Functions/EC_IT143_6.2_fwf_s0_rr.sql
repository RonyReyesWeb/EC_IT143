/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s0_rr
PURPOSE: Fun with Functions - Step 0: Materialize the W3 Schools Customers view into a table

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Run the course script dbo.v_w3_schools_customers.sql FIRST to create the view.
Then this script uses SELECT INTO to create the table. Skip it if the table already exists.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Create the table from the view (SELECT INTO creates a new table)
IF OBJECT_ID('dbo.t_w3_schools_customers', 'U') IS NULL
BEGIN
    SELECT v.*
      INTO dbo.t_w3_schools_customers
      FROM dbo.v_w3_schools_customers AS v;
END;
GO

-- Check the result
SELECT *
  FROM dbo.t_w3_schools_customers;
