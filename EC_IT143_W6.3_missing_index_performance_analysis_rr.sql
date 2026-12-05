/*****************************************************************************************************************
NAME:    EC_IT143_W6.3_missing_index_performance_analysis_rr
PURPOSE: Performance Analysis - use execution plans and missing index recommendations to improve two queries
         on two different AdventureWorks tables (Person.Address and Person.Person)

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/27/2026   RREYES        1. Built this script for EC IT143


RUNTIME: 
1s

NOTES: 
How to use this script:
  1. Turn on the Actual Execution Plan: Query > Include Actual Execution Plan (Ctrl + M).
  2. Run each "BEFORE" query. In the Execution plan tab, look at the green "Missing Index" message and hover
     over the SELECT operator to read the Estimated Subtree Cost.
  3. Right-click the green message > Missing Index Details. SSMS opens the recommended CREATE INDEX script.
  4. Give the index a name and run it (the CREATE INDEX statements below match the recommendation).
  5. Run the "AFTER" query and compare the Estimated Subtree Cost and the logical reads in the Messages tab.

  If your AdventureWorks database has a different name (for example AdventureWorks), change the USE line.
  If SSMS recommends slightly different INCLUDE columns, use the script SSMS gives you.
******************************************************************************************************************/

USE AdventureWorks2022;
GO

-- Show reads and time in the Messages tab, so we can compare before and after
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

-- Clean start: remove the indexes if this script was already run before
DROP INDEX IF EXISTS IX_Address_City ON Person.Address;
DROP INDEX IF EXISTS IX_SalesOrderDetail_CarrierTrackingNumber ON Sales.SalesOrderDetail;
DROP INDEX IF EXISTS IX_Person_Suffix ON Person.Person;
GO


/*****************************************************************************************************************
QUERY 1 - Person.Address
Question: Which addresses are in the city of Bothell?
City is a character field that is not the first column of any index, so SQL Server has to scan the whole table.
******************************************************************************************************************/

-- 1A. BEFORE: expect a Clustered Index Scan and a Missing Index recommendation
SELECT pa.AddressID
     , pa.AddressLine1
     , pa.City
     , pa.PostalCode
  FROM Person.Address AS pa
 WHERE pa.City = 'Bothell';
GO

-- 1B. Create the recommended index (from Missing Index Details, Impact 97.96)
CREATE NONCLUSTERED INDEX IX_Address_City
    ON Person.Address (City);
GO

-- 1C. AFTER: expect an Index Seek, a lower Estimated Subtree Cost, and fewer logical reads
SELECT pa.AddressID
     , pa.AddressLine1
     , pa.City
     , pa.PostalCode
  FROM Person.Address AS pa
 WHERE pa.City = 'Bothell';
GO


/*****************************************************************************************************************
QUERY 2 - Person.Person
Question: Which people have the suffix 'Jr.'?
Suffix is a character field with no index, so SQL Server has to scan the whole table (about 20,000 rows).
******************************************************************************************************************/

-- 2A. BEFORE: expect a scan and a Missing Index recommendation
SELECT p.BusinessEntityID
     , p.FirstName
     , p.LastName
     , p.Suffix
  FROM Person.Person AS p
 WHERE p.Suffix = 'Jr.';
GO

-- 2B. Create the recommended index (from Missing Index Details)
CREATE NONCLUSTERED INDEX IX_Person_Suffix
    ON Person.Person (Suffix)
    INCLUDE (FirstName, LastName);
GO

-- 2C. AFTER: expect an Index Seek and a lower Estimated Subtree Cost
SELECT p.BusinessEntityID
     , p.FirstName
     , p.LastName
     , p.Suffix
  FROM Person.Person AS p
 WHERE p.Suffix = 'Jr.';
GO

SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO

/*****************************************************************************************************************
RESULTS (fill in from your own execution plans)
Query 1 - Person.Address           Estimated Subtree Cost  BEFORE: ________   AFTER: ________
Query 2 - Person.Person            Estimated Subtree Cost  BEFORE: ________   AFTER: ________
******************************************************************************************************************/
