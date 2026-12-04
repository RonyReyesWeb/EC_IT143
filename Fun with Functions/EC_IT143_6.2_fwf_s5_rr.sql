/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s5_rr
PURPOSE: Fun with Functions - Step 5: Create a user-defined scalar function (first name)

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 5 of the method: turn the tested logic into a reusable scalar function.
A scalar function takes at least one input parameter and returns a single value.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

DROP FUNCTION IF EXISTS dbo.udf_parse_first_name;
GO

CREATE FUNCTION dbo.udf_parse_first_name
(
    @v_combined_name AS VARCHAR(500)   -- the full contact name, for example 'Maria Anders'
)
RETURNS VARCHAR(100)
/*****************************************************************************************************************
NAME:    dbo.udf_parse_first_name
PURPOSE: Return the first name from a combined name (everything before the first space)

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this function for EC IT143

NOTES:
Adapted from https://stackoverflow.com/questions/24199072/split-firstname-and-lastname-but-only-on-first-space
If there is no space, the whole name is returned.

TEST:   SELECT dbo.udf_parse_first_name('Maria Anders');   -- returns 'Maria'
******************************************************************************************************************/
AS
BEGIN
    DECLARE @v_first_name AS VARCHAR(100);

    -- Take everything to the left of the first space
    SET @v_first_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') - 1);

    RETURN @v_first_name;
END;
GO

-- Quick test
SELECT dbo.udf_parse_first_name('Maria Anders') AS first_name;
