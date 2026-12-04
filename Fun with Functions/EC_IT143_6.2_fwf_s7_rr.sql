/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s7_rr
PURPOSE: Fun with Functions - Step 7: Perform a "0 results expected" test

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 7 of the method: this query returns ZERO rows if the function matches the ad hoc query.
It uses a Common Table Expression (CTE).

******************************************************************************************************************/

USE EC_IT143_DA;
GO

WITH s1 AS
(
    SELECT t.ContactName
         , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name_ad_hoc
         , dbo.udf_parse_first_name(t.ContactName)                       AS first_name_udf
      FROM dbo.t_w3_schools_customers AS t
)
SELECT s1.*
  FROM s1
 WHERE s1.first_name_ad_hoc <> s1.first_name_udf;   -- 0 rows = the function works
