/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_Simpsons_rr
PURPOSE: My Communities Analysis - Create Answers - Simpsons family credit card spending

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/08/2026   RREYES        1. Built this script for EC IT143
1.1     11/18/2026   RREYES        2. Replaced Q3 with a question from classmate Nsima Patrick


RUNTIME: 
1s

NOTES: 
This script answers four questions about my My Communities data set using the method from the
Answer-Focused Approach for T-SQL Data Manipulation (question, answer plan, ad hoc query).

******************************************************************************************************************/

USE Simpsons;
GO

/*****************************************************************************************************************
Q1 (Author: Rony Reyes)
How much did each family member spend on the Planet Express card in each spending category? Please show the
member's name, job title from Family_Data, the category, and the total amount so we can see where our money goes.

A1: Group Planet_Express by Card_Member and Category, and join Family_Data on name to bring in the job title.
A LEFT JOIN keeps card members who are not listed in Family_Data.
******************************************************************************************************************/

SELECT pe.Card_Member                 AS member_name
     , fd.Job_Title                   AS job_title
     , pe.Category                    AS category
     , COUNT(*)                       AS transaction_count
     , ROUND(SUM(pe.Amount), 2)       AS total_amount
  FROM dbo.Planet_Express AS pe
       LEFT JOIN dbo.Family_Data AS fd ON fd.Name = pe.Card_Member
 GROUP BY pe.Card_Member
        , fd.Job_Title
        , pe.Category
 ORDER BY pe.Card_Member
        , total_amount DESC;


/*****************************************************************************************************************
Q2 (Author: Rony Reyes)
Which family member has the highest combined spending across both credit cards? I need the member's name, total
debits from FBS Viza Costmo, total amount from Planet Express, and the combined total to recommend a monthly budget.

A2: Total each card by member, then combine them with a FULL OUTER JOIN on the member's name so nobody is lost
if they only used one card. Planet Express negative amounts are payments and refunds, so only purchases
(Amount > 0) are counted. The first row is the highest combined spender.
******************************************************************************************************************/

WITH viza AS
(
    SELECT UPPER(v.Member_Name)       AS member_name
         , SUM(v.Debit)               AS viza_debits
      FROM dbo.FBS_Viza_Costmo AS v
     GROUP BY UPPER(v.Member_Name)
),
planet AS
(
    SELECT UPPER(pe.Card_Member)      AS member_name
         , SUM(pe.Amount)             AS planet_amount
      FROM dbo.Planet_Express AS pe
     WHERE pe.Amount > 0                -- purchases only (negative rows are card payments and refunds)
     GROUP BY UPPER(pe.Card_Member)
)
SELECT COALESCE(v.member_name, p.member_name)                       AS member_name
     , ROUND(ISNULL(v.viza_debits, 0), 2)                           AS viza_debits
     , ROUND(ISNULL(p.planet_amount, 0), 2)                         AS planet_amount
     , ROUND(ISNULL(v.viza_debits, 0) + ISNULL(p.planet_amount, 0), 2) AS combined_total
  FROM viza AS v
       FULL OUTER JOIN planet AS p ON p.member_name = v.member_name
 ORDER BY combined_total DESC;


/*****************************************************************************************************************
Q3 (Author: Nsima Patrick - classmate, from his 4.3 Collaboration Corner post)
What is the total spending for each department across both credit cards? Please show the department from
Family_Data, the total from FBS Viza Costmo, the total from Planet Express, and the combined total so we can see
which department spends the most.

A3: Put the transactions from both cards into one list with UNION ALL (Viza debits and Planet Express amounts),
keeping only Planet Express purchases (Amount > 0), join that list to Family_Data on the member's name to get the department, then group by department.
******************************************************************************************************************/

WITH all_spending AS
(
    SELECT v.Member_Name               AS member_name
         , 'FBS Viza Costmo'           AS card
         , v.Debit                     AS amount
      FROM dbo.FBS_Viza_Costmo AS v
     WHERE v.Debit IS NOT NULL

    UNION ALL

    SELECT pe.Card_Member              AS member_name
         , 'Planet Express'            AS card
         , pe.Amount                   AS amount
      FROM dbo.Planet_Express AS pe
     WHERE pe.Amount > 0               -- purchases only (negative rows are card payments and refunds)
)
SELECT fd.Department                                                          AS department
     , ROUND(SUM(CASE WHEN s.card = 'FBS Viza Costmo' THEN s.amount ELSE 0 END), 2) AS viza_total
     , ROUND(SUM(CASE WHEN s.card = 'Planet Express'  THEN s.amount ELSE 0 END), 2) AS planet_total
     , ROUND(SUM(s.amount), 2)                                                AS combined_total
  FROM all_spending AS s
       JOIN dbo.Family_Data AS fd ON fd.Name = s.member_name
 GROUP BY fd.Department
 ORDER BY combined_total DESC;


/*****************************************************************************************************************
Q4 (Author: Rony Reyes)
How has family spending on the FBS Viza Costmo card changed from year to year? Please show the year, each member's
name and job title, the number of transactions, and total debits so we can see whether spending is growing.

A4: Group FBS_Viza_Costmo by YEAR(Date) and member, counting only debit transactions, and join Family_Data on
name for the job title.
******************************************************************************************************************/

SELECT YEAR(v.Date)                  AS spending_year
     , v.Member_Name                 AS member_name
     , fd.Job_Title                  AS job_title
     , COUNT(*)                      AS transaction_count
     , ROUND(SUM(v.Debit), 2)        AS total_debits
  FROM dbo.FBS_Viza_Costmo AS v
       LEFT JOIN dbo.Family_Data AS fd ON fd.Name = v.Member_Name
 WHERE v.Debit IS NOT NULL
 GROUP BY YEAR(v.Date)
        , v.Member_Name
        , fd.Job_Title
 ORDER BY spending_year
        , v.Member_Name;
