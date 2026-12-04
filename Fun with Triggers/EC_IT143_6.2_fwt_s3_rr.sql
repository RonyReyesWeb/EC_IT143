/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s3_rr
PURPOSE: Fun with Triggers - Step 3: Research and test a solution

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 3 of the method: research and test.
Source: https://learn.microsoft.com/en-us/sql/relational-databases/tables/add-columns-to-a-table-database-engine
Source: https://www.mssqltips.com/sqlservertip/2322/mimic-timestamp-behavior-of-other-database-platforms-to-store-last-modified-date/

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Add the audit columns (only if they do not exist yet)
IF COL_LENGTH('dbo.t_w3_schools_customers', 'last_modified_date') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers
        ADD last_modified_date DATETIME DEFAULT GETDATE();
GO

IF COL_LENGTH('dbo.t_w3_schools_customers', 'last_modified_by') IS NULL
    ALTER TABLE dbo.t_w3_schools_customers
        ADD last_modified_by VARCHAR(50) DEFAULT SUSER_NAME();
GO

-- Check the new columns (existing rows are NULL because the DEFAULT only works on INSERT)
SELECT t.CustomerID
     , t.ContactName
     , t.last_modified_date
     , t.last_modified_by
  FROM dbo.t_w3_schools_customers AS t;
