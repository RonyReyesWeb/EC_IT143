/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s2_rr
PURPOSE: Fun with Functions - Step 2: Begin creating an answer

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

-- Q1: How do I extract the first name from the contact name?

-- A1: The ContactName column has the first name and the last name separated by a space.
--     So the first name is everything to the LEFT of the first space.
--     Next step: find the position of the first space with CHARINDEX, then use LEFT to cut the
--     text up to that position.
--     Edge case: if a name has no space, the whole name is the first name.
