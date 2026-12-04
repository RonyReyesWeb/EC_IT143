/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s8_rr
PURPOSE: Fun with Functions - Step 8: Ask the next question (last name) and repeat the process

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 8 of the method: ask the next question and run steps 1 to 7 again, this time for the last name.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

-- Step 8 / Step 1 again
-- Q2: How do I extract the last name from the contact name?

-- Step 2 again
-- A2: The last name is everything to the RIGHT of the first space.
--     Use CHARINDEX to find the space, then SUBSTRING from the next character to the end.
--     If there is no space, there is no last name, so return an empty string.

-- Step 3 / 4 again: ad hoc query
SELECT t.ContactName
     , CASE WHEN CHARINDEX(' ', t.ContactName) = 0 THEN ''
            ELSE LTRIM(SUBSTRING(t.ContactName, CHARINDEX(' ', t.ContactName) + 1, LEN(t.ContactName)))
       END AS last_name
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.ContactName;
GO

-- Step 5 again: create the last name function
DROP FUNCTION IF EXISTS dbo.udf_parse_last_name;
GO

CREATE FUNCTION dbo.udf_parse_last_name
(
    @v_combined_name AS VARCHAR(500)   -- the full contact name, for example 'Maria Anders'
)
RETURNS VARCHAR(100)
/*****************************************************************************************************************
NAME:    dbo.udf_parse_last_name
PURPOSE: Return the last name from a combined name (everything after the first space)

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this function for EC IT143

NOTES:
Adapted from https://stackoverflow.com/questions/24199072/split-firstname-and-lastname-but-only-on-first-space
If there is no space, an empty string is returned.

TEST:   SELECT dbo.udf_parse_last_name('Maria Anders');   -- returns 'Anders'
******************************************************************************************************************/
AS
BEGIN
    DECLARE @v_last_name AS VARCHAR(100);

    -- Take everything to the right of the first space
    SET @v_last_name = CASE WHEN CHARINDEX(' ', @v_combined_name) = 0 THEN ''
                            ELSE LTRIM(SUBSTRING(@v_combined_name, CHARINDEX(' ', @v_combined_name) + 1, LEN(@v_combined_name)))
                       END;

    RETURN @v_last_name;
END;
GO

-- Step 6 again: compare side by side (first name, last name, ad hoc vs UDF)
SELECT t.ContactName
     , dbo.udf_parse_first_name(t.ContactName) AS first_name_udf
     , CASE WHEN CHARINDEX(' ', t.ContactName) = 0 THEN ''
            ELSE LTRIM(SUBSTRING(t.ContactName, CHARINDEX(' ', t.ContactName) + 1, LEN(t.ContactName)))
       END                                     AS last_name_ad_hoc
     , dbo.udf_parse_last_name(t.ContactName)  AS last_name_udf
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.ContactName;
GO

-- Step 7 again: "0 results expected" test for the last name
WITH s1 AS
(
    SELECT t.ContactName
         , CASE WHEN CHARINDEX(' ', t.ContactName) = 0 THEN ''
                ELSE LTRIM(SUBSTRING(t.ContactName, CHARINDEX(' ', t.ContactName) + 1, LEN(t.ContactName)))
           END                                    AS last_name_ad_hoc
         , dbo.udf_parse_last_name(t.ContactName) AS last_name_udf
      FROM dbo.t_w3_schools_customers AS t
)
SELECT s1.*
  FROM s1
 WHERE s1.last_name_ad_hoc <> s1.last_name_udf;   -- 0 rows = the function works

-- Next question: How do I handle a contact name with a middle name, like 'Ana Maria Trujillo'?
