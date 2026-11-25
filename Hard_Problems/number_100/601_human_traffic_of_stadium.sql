/*
601 Human Traffic of Stadium 


Table: Stadium

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| id            | int     |
| visit_date    | date    |
| people        | int     |
+---------------+---------+
visit_date is the column with unique values for this table.
Each row of this table contains the visit date and visit id to the stadium with the number of people during the visit.
As the id increases, the date increases as well.
 

Write a solution to display the records with three or more rows with consecutive id's,
 and the number of people is greater than or equal to 100 for each.

Retugrp the result table ordered by visit_date in ascending order.

The result format is in the following example.

 

Example 1:

Input: 
Stadium table:
+------+------------+-----------+
| id   | visit_date | people    |
+------+------------+-----------+
| 1    | 2017-01-01 | 10        |
| 2    | 2017-01-02 | 109       |
| 3    | 2017-01-03 | 150       |
| 4    | 2017-01-04 | 99        |
| 5    | 2017-01-05 | 145       |
| 6    | 2017-01-06 | 1455      |
| 7    | 2017-01-07 | 199       |
| 8    | 2017-01-09 | 188       |
+------+------------+-----------+
Output: 
+------+------------+-----------+
| id   | visit_date | people    |
+------+------------+-----------+
| 5    | 2017-01-05 | 145       |
| 6    | 2017-01-06 | 1455      |
| 7    | 2017-01-07 | 199       |
| 8    | 2017-01-09 | 188       |
+------+------------+-----------+
Explanation: 
The four rows with ids 5, 6, 7, and 8 have consecutive ids and each of them has >= 100 people attended. Note that row 8 was included even though the visit_date was not the next day after row 7.
The rows with ids 2 and 3 are not included because we need at least three consecutive ids.


*/    DROP TABLE IF EXISTS stadium CASCADE;


    CREATE TABLE Stadium (
        id INT PRIMARY KEY,
        visit_date DATE UNIQUE,
        people INT
    );

    INSERT INTO Stadium (id, visit_date, people) VALUES
    (1, '2017-01-01', 10),
    (2, '2017-01-02', 109),
    (3, '2017-01-03', 150),
    (4, '2017-01-04', 99),
    (5, '2017-01-05', 145),
    (6, '2017-01-06', 1455),
    (7, '2017-01-07', 199),
    (8, '2017-01-09', 188);


     -- ### Solution 1

    -- Write a solution to display the records with three or more rows with consecutive id's,
    -- and the number of people is greater than or equal to 100 for each.

    -- Retugrp the result table ordered by visit_date in ascending order.

    WITH stats AS (
            SELECT
        id,
        visit_date,
        people,
        id - ROW_NUMBER() OVER (ORDER BY id) AS grp
    FROM Stadium
    WHERE people >= 100

    )
    SELECT id,
           visit_date,
           people
    FROM stats
    WHERE grp IN (
        SELECT grp
        FROM stats
        GROUP BY grp
        HAVING COUNT(*) >= 3
    );


    ### Solution 2

    WITH stats AS ( 
        SELECT
            id,
            visit_date,
            people,
            id - ROW_NUMBER() OVER(ORDER BY id) AS grp
        FROM stadium
        WHERE people >= 100   
    ), class AS (
          SELECT
              COUNT(*) AS user_count,
              grp
          FROM stats 
          GROUP BY grp
          HAVING COUNT(*) >= 3
       )
       SELECT 
          s.id,
          s.visit_date,
          s.people
       FROM stats s 
       JOIN class c 
       ON c.grp = s.grp    


WITH cte AS (
  SELECT 
     id, 
     visit_date,
     people,
     LAG(id) OVER(ORDER BY id ) AS prev_1,
     LAG(id,2) OVER(ORDER BY id ) AS prev_2,
     LAG(id,3) OVER(ORDER BY id ) AS prev_3
  FROM  Stadium  
  
)
SELECT 
  id,
  visit_date,
  people
FROM cte 
WHERE id - 1 = prev_1
AND id - 2 = prev_2
AND id - 3 = prev_3  
AND people >= 100

        
