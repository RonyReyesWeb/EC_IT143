/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_s6_rr
PURPOSE: Fun with Functions - Step 6: Compare UDF results to ad hoc query results

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/18/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
Step 6 of the method: view the function result and the ad hoc result side by side.

******************************************************************************************************************/

USE EC_IT143_DA;
GO

SELECT t.ContactName
     , LEFT(t.ContactName, CHARINDEX(' ', t.ContactName + ' ') - 1) AS first_name_ad_hoc
     , dbo.udf_parse_first_name(t.ContactName)                       AS first_name_udf
  FROM dbo.t_w3_schools_customers AS t
 ORDER BY t.ContactName;
