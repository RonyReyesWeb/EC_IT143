/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwt_s2_rr
PURPOSE: Fun with Triggers - Step 2: Begin creating an answer

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 2 of the method: write where I am in the answer and what the next logical step is.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Q1: How do I keep track of when a record was last modified?

-- A1: First I need columns to store that information: last_modified_date (and later last_modified_by).
--     A DEFAULT constraint only fills a value when a row is INSERTED, not when it is UPDATED.
--     So I also need an AFTER UPDATE trigger that sets last_modified_date = GETDATE()
--     every time a row changes.
--     Next step: add the columns to dbo.t_w3_schools_customers.
