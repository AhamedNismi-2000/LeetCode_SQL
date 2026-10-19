/*
550. Game Play Analysis IV


Table: Activity
+--------------+---------+
| Column Name  | Type    |
+--------------+---------+
| player_id    | int     |
| device_id    | int     |
| event_date   | date    |
| games_played | int     |
+--------------+---------+
(player_id, event_date) is the primary key (combination of columns with unique values) of this table.
This table shows the activity of players of some games.
Each row is a record of a player who logged in and played a number of games (possibly 0) before logging out on someday using some device.

Write a solution to report the fraction of players that logged in again on the day after the day they first logged in, 
rounded to 2 decimal places. In other words, you need to determine the number of players who logged in on the day immediately 
following their initial login, and divide it by the number of total players.

The result format is in the following example.

 

Example 1:

Input: 
Activity table:
+-----------+-----------+------------+--------------+
| player_id | device_id | event_date | games_played |
+-----------+-----------+------------+--------------+
| 1         | 2         | 2016-03-01 | 5            |
| 1         | 2         | 2016-03-02 | 6            |
| 2         | 3         | 2017-06-25 | 1            |
| 3         | 1         | 2016-03-02 | 0            |
| 3         | 4         | 2018-07-03 | 5            |
+-----------+-----------+------------+--------------+
Output: 
+-----------+
| fraction  |
+-----------+
| 0.33      |
+-----------+
Explanation: 
Only the player with id 1 logged back in after the first day he had logged in so the answer is 1/3 = 0.33

*/
 DROP TABLE IF EXISTS Activity CASCADE;






CREATE TABLE Activity (
    player_id INT,
    device_id INT,
    event_date DATE,
    games_played INT,
    PRIMARY KEY (player_id, event_date)
);

INSERT INTO Activity (player_id, device_id, event_date, games_played) VALUES
(1, 2, '2016-03-01', 5),
(1, 2, '2016-03-02', 6),
(2, 3, '2017-06-25', 1),
(3, 1, '2016-03-02', 0),
(3, 4, '2018-07-03', 5);

 


 --- ### Solution 1

 SELECT 
       ROUND(COUNT(DISTINCT player_id),2) / (SELECT COUNT(DISTINCT player_id) FROM activity) AS fraction
  FROM activity
  GROUP BY player_id   
  HAVING  MIN(event_date) + INTERVAL '1 DAY' =  MAX(event_date)


-- ### Solution 2 
WITH first_log AS (
    SELECT 
        player_id,
        MIN(event_date) AS log_in
    FROM Activity
    GROUP BY player_id
)

SELECT ROUND(
    COUNT(*)::decimal / (SELECT COUNT(DISTINCT player_id) FROM Activity),
    2)
FROM first_log fl
 JOIN Activity a
 ON fl.player_id = a.player_id
 WHERE  a.event_date = fl.log_in + INTERVAL '1 day';

-- or 

    WITH first_log AS (
        SELECT 
            player_id,
            MIN(event_date) AS log_in
        FROM Activity
        GROUP BY player_id
    )

    SELECT ROUND(
        COUNT(*)::decimal / (SELECT COUNT(DISTINCT player_id) FROM Activity),
        2
    ) AS fraction
    FROM first_log fl
    JOIN Activity a
    ON fl.player_id = a.player_id
    AND a.event_date = fl.log_in + INTERVAL '1 day';



-- ### Solution Using Self Join 
-- Not Suitable for the large dataset need to find the MIN date  

    SELECT ROUND(
        COUNT(*)::decimal / (SELECT COUNT(DISTINCT player_id) FROM Activity),
        2
    ) AS fraction
    FROM Activity a1
   JOIN Activity a2
    ON a1.player_id = a2.player_id
    AND a1.event_date = a2.event_date + INTERVAL '1 day';


