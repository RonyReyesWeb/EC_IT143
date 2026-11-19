/*****************************************************************************************************************
NAME:    EC_IT143_W5.2_MyFC_rr
PURPOSE: My Communities Analysis - Create Answers - MyFC youth soccer club

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     11/08/2026   RREYES        1. Built this script for EC IT143
1.1     11/18/2026   RREYES        2. Replaced Q4 with a question from classmate Nsima Patrick


RUNTIME: 
1s

NOTES: 
This script answers four questions about my My Communities data set using the method from the
Answer-Focused Approach for T-SQL Data Manipulation (question, answer plan, ad hoc query).

******************************************************************************************************************/

USE MyFC;
GO

/*****************************************************************************************************************
Q1 (Author: Rony Reyes)
Which team has the highest total month-to-date salary cost on the most recent as-of date? I need to see the team
code, the number of players on that team, and the total mtd_salary so I can compare payroll across age groups.

A1: Join tblPlayerFact to tblPlayerDim (pl_id) and tblTeamDim (t_id), keep only the latest as_of_date, then group
by team. The first row is the team with the highest payroll.
******************************************************************************************************************/

SELECT t.t_code                  AS team_code
     , COUNT(DISTINCT p.pl_id)   AS player_count
     , SUM(f.mtd_salary)         AS total_mtd_salary
  FROM dbo.tblPlayerFact AS f
       JOIN dbo.tblPlayerDim AS p ON p.pl_id = f.pl_id
       JOIN dbo.tblTeamDim   AS t ON t.t_id  = p.t_id
 WHERE f.as_of_date = (SELECT MAX(as_of_date) FROM dbo.tblPlayerFact)
 GROUP BY t.t_code
 ORDER BY total_mtd_salary DESC;


/*****************************************************************************************************************
Q2 (Author: Rony Reyes)
Does each position currently have enough players to meet its target? Please show the position name, p_target, and
the actual number of players assigned to each position so I can see where we are short or over.

A2: p_target is a roster target, so I compare it to the actual count of players for each team and position.
A negative difference means the team is short in that position; a positive difference means it is over.
******************************************************************************************************************/

SELECT t.t_code                         AS team_code
     , pos.p_name                       AS position_name
     , pos.p_target                     AS target_players
     , COUNT(p.pl_id)                   AS actual_players
     , COUNT(p.pl_id) - pos.p_target    AS difference
  FROM dbo.tblTeamDim AS t
       CROSS JOIN dbo.tblPositionDim AS pos
       LEFT JOIN dbo.tblPlayerDim AS p ON p.t_id = t.t_id
                                      AND p.p_id = pos.p_id
 GROUP BY t.t_id
        , t.t_code
        , pos.p_id
        , pos.p_name
        , pos.p_target
 ORDER BY t.t_id
        , pos.p_id;


/*****************************************************************************************************************
Q3 (Author: Rony Reyes)
Who are the five highest-paid players in the club based on month-to-date salary? I need each player's full name,
jersey number, team code, position name, and mtd_salary to review whether pay matches each player's role.

A3: Join all four MyFC tables, keep the latest as_of_date, and return the top five salaries.
******************************************************************************************************************/

SELECT TOP 5
       p.pl_name       AS player_name
     , p.pl_num        AS jersey_number
     , t.t_code        AS team_code
     , pos.p_name      AS position_name
     , f.mtd_salary    AS mtd_salary
  FROM dbo.tblPlayerFact AS f
       JOIN dbo.tblPlayerDim   AS p   ON p.pl_id  = f.pl_id
       JOIN dbo.tblTeamDim     AS t   ON t.t_id   = p.t_id
       JOIN dbo.tblPositionDim AS pos ON pos.p_id = p.p_id
 WHERE f.as_of_date = (SELECT MAX(as_of_date) FROM dbo.tblPlayerFact)
 ORDER BY f.mtd_salary DESC;


/*****************************************************************************************************************
Q4 (Author: Nsima Patrick - classmate, from his 4.3 Collaboration Corner post)
What is the total month-to-date salary for each position in the club? Please show the position name, the number
of players in that position, and the total mtd_salary so we can see which positions cost the club the most.

A4: Join tblPlayerFact to tblPlayerDim (pl_id) and tblPositionDim (p_id), keep only the latest as_of_date, then
group by position. The first row is the position with the highest total salary.
******************************************************************************************************************/

SELECT pos.p_name                   AS position_name
     , COUNT(DISTINCT p.pl_id)      AS player_count
     , SUM(f.mtd_salary)            AS total_mtd_salary
  FROM dbo.tblPlayerFact AS f
       JOIN dbo.tblPlayerDim   AS p   ON p.pl_id  = f.pl_id
       JOIN dbo.tblPositionDim AS pos ON pos.p_id = p.p_id
 WHERE f.as_of_date = (SELECT MAX(as_of_date) FROM dbo.tblPlayerFact)
 GROUP BY pos.p_id
        , pos.p_name
 ORDER BY total_mtd_salary DESC;
