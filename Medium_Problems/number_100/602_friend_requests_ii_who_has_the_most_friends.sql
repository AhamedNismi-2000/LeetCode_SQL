/*
602. Friend Requests II: Who Has the Most Friends

Table: RequestAccepted

+----------------+---------+
| Column Name    | Type    |
+----------------+---------+
| requester_id   | int     |
| accepter_id    | int     |
| accept_date    | date    |
+----------------+---------+
(requester_id, accepter_id) is the primary key (combination of columns with unique values) for this table.
This table contains the ID of the user who sent the request, the ID of the user who received the request, and the date when the request was accepted.
 

Write a solution to find the people who have the most friends and the most friends number.

The test cases are generated so that only one person has the most friends.

The result format is in the following example.

 

Example 1:

Input: 
RequestAccepted table:
+--------------+-------------+-------------+
| requester_id | accepter_id | accept_date |
+--------------+-------------+-------------+
| 1            | 2           | 2016/06/03  |
| 1            | 3           | 2016/06/08  |
| 2            | 3           | 2016/06/08  |
| 3            | 4           | 2016/06/09  |
+--------------+-------------+-------------+
Output: 
+----+-----+
| id | num |
+----+-----+
| 3  | 3   |
+----+-----+
Explanation: 
The person with id 3 is a friend of people 1, 2, and 4, so he has three friends in total, which is the most number than any others.
 

*/
 DROP TABLE IF EXISTS RequestAccepted CASCADE;

 


CREATE TABLE RequestAccepted (
    requester_id INT,
    accepter_id INT,
    accept_date DATE,
    PRIMARY KEY (requester_id, accepter_id)
);

INSERT INTO RequestAccepted (requester_id, accepter_id, accept_date) VALUES
(1, 2, '2016-06-03'),
(1, 3, '2016-06-08'),
(2, 3, '2016-06-08'),
(3, 4, '2016-06-09');


 --Solution  CTE 1
 
    WITH friends AS (
        SELECT requester_id AS id
        FROM RequestAccepted
        UNION ALL
        SELECT accepter_id AS id
        FROM RequestAccepted
    ),
    friend_counts AS (
        SELECT id, COUNT(*) AS num
        FROM friends
        GROUP BY id
    )
    , max_count AS (
        SELECT MAX(num) AS num
        FROM friend_counts
    )
    SELECT *
    FROM friend_counts fc
    JOIN max_count mc ON fc.num = mc.num;
    
 
 --Solution  CTE 2

    WITH friends AS (
        SELECT requester_id AS id
        FROM RequestAccepted
        UNION ALL
        SELECT accepter_id AS id
        FROM RequestAccepted
    ),
    friend_counts AS (
        SELECT id, COUNT(*) AS num
        FROM friends
        GROUP BY id
    )
     SELECT id,
            num
     FROM friend_counts
     WHERE num = (SELECT MAX(num) FROM friend_counts )       
    
  

-- ### Solution 2 Subquery 
 
    SELECT id, COUNT(*) AS num
    FROM (
        SELECT requester_id AS id
        FROM RequestAccepted
        UNION ALL
        SELECT accepter_id AS id
        FROM RequestAccepted
    ) AS friends
    GROUP BY id
    ORDER BY num DESC
    LIMIT 1;


   --- Solution 3 
   
    WITH  common AS (
     SELECT 
       requester_id AS id,
       COUNT(*) AS num
     FROM RequestAccepted
     GROUP BY requester_id  

       UNION 
     SELECT 
        accepter_id AS id,
        COUNT(*) AS num
     FROM RequestAccepted
     GROUP BY accepter_id  
  )
     SELECT id, 
            SUM(num) 
     FROM common
     GROUP BY id 
     ORDER BY  SUM(num) DESC
     LIMIT 1 