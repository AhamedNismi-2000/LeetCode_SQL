/*
1341 Movie Rating


Table: Movies
+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| movie_id      | int     |
| title         | varchar |
+---------------+---------+
movie_id is the primary key (column with unique values) for this table.
title is the name of the movie.
Each movie has a unique title.
Table: Users

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| user_id       | int     |
| name          | varchar |
+---------------+---------+
user_id is the primary key (column with unique values) for this table.
The column 'name' has unique values.
Table: MovieRating

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| movie_id      | int     |
| user_id       | int     |
| rating        | int     |
| created_at    | date    |
+---------------+---------+
(movie_id, user_id) is the primary key (column with unique values) for this table.
This table contains the rating of a movie by a user in their review.
created_at is the user's review date. 
 

Write a solution to:

Find the name of the user who has rated the greatest number of movies. 
In case of a tie, return the lexicographically smaller user name.
Find the movie name with the highest average rating in February 2020. 
In case of a tie, return the lexicographically smaller movie name.
The result format is in the following example.

 

Example 1:

Input: 
Movies table:
+-------------+--------------+
| movie_id    |  title       |
+-------------+--------------+
| 1           | Avengers     |
| 2           | Frozen 2     |
| 3           | Joker        |
+-------------+--------------+
Users table:
+-------------+--------------+
| user_id     |  name        |
+-------------+--------------+
| 1           | Daniel       |
| 2           | Monica       |
| 3           | Maria        |
| 4           | James        |
+-------------+--------------+
MovieRating table:
+-------------+--------------+--------------+-------------+
| movie_id    | user_id      | rating       | created_at  |
+-------------+--------------+--------------+-------------+
| 1           | 1            | 3            | 2020-01-12  |
| 1           | 2            | 4            | 2020-02-11  |
| 1           | 3            | 2            | 2020-02-12  |
| 1           | 4            | 1            | 2020-01-01  |
| 2           | 1            | 5            | 2020-02-17  | 
| 2           | 2            | 2            | 2020-02-01  | 
| 2           | 3            | 2            | 2020-03-01  |
| 3           | 1            | 3            | 2020-02-22  | 
| 3           | 2            | 4            | 2020-02-25  | 
+-------------+--------------+--------------+-------------+
Output: 
+--------------+
| results      |
+--------------+
| Daniel       |
| Frozen 2     |
+--------------+
Explanation: 
Daniel and Monica have rated 3 movies ("Avengers", "Frozen 2" and "Joker") but Daniel is smaller lexicographically.
Frozen 2 and Joker have a rating average of 3.5 in February but Frozen 2 is smaller lexicographically.

*/

 DROP TABLE IF EXISTS Movies, Users, MovieRating  CASCADE;




CREATE TABLE Movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(255)
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE MovieRating (
    movie_id INT,
    user_id INT,
    rating INT,
    created_at DATE,
    PRIMARY KEY (movie_id, user_id),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Movies (movie_id, title) VALUES
(1, 'Avengers'),
(2, 'Frozen 2'),
(3, 'Joker');

INSERT INTO Users (user_id, name) VALUES
(1, 'Daniel'),
(2, 'Monica'),
(3, 'Maria'),
(4, 'James');

INSERT INTO MovieRating (movie_id, user_id, rating, created_at) VALUES
(1, 1, 3, '2020-01-12'),
(1, 2, 4, '2020-02-11'),
(1, 3, 2, '2020-02-12'),
(1, 4, 1, '2020-01-01'),
(2, 1, 5, '2020-02-17'),
(2, 2, 2, '2020-02-01'),
(2, 3, 2, '2020-03-01'),
(3, 1, 3, '2020-02-22'),
(3, 2, 4, '2020-02-25');

-- ### Solution 1 CTE 
    
  WITH top_rater AS (
    SELECT 
       u.name AS results,
       COUNT(u.user_id) AS highest 
    FROM users u 
    JOIN MovieRating mr
    ON mr.user_id=u.user_id 
    GROUP BY u.name 
    ORDER BY u.name ASC
    LIMIT 1 
   ) , 

   top_movie AS (
    SELECT 
          DISTINCT m.title AS results ,
          ROUND(AVG(rating) OVER(PARTITION BY mr.movie_id ORDER BY mr.movie_id),2) AS top_rated
    FROM  movies m 
    JOIN  MovieRating mr
    ON    mr.movie_id=m.movie_id 
    WHERE created_at BETWEEN '2020-02-01' AND '2020-02-29'
    ORDER BY top_rated DESC, results ASC
    LIMIT 1 
   )
   SELECT results FROM top_rater
   UNION 
   SELECT results FROM top_movie


   -- ### Solution 2 
    
    (
     SELECT  u.name AS results 
     FROM    users u 
     JOIN    MovieRating mr
     ON      mr.user_id = u.user_id
     GROUP BY u.name
     ORDER BY COUNT(*) DESC , u.name ASC 
     LIMIT 1 
   )
    UNION ALL 
    (
     SELECT m.title AS results
     FROM Movies m 
     JOIN MovieRating mr 
     ON   m.movie_id = mr.movie_id
     WHERE mr.created_at >= '2020-02-01'
     AND   mr.created_at < '2020-03-01'
     GROUP BY m.title   
     ORDER BY AVG(rating) DESC ,m.title ASC 
     LIMIT 1 
    )

    --- Solution 3

   (
   WITH  great_user AS (

     SELECT 
       u.user_id,
       u.name AS results ,
       COUNT(*) AS cnt 
     FROM users u
     JOIN MovieRating m
     ON u.user_id = m.user_id
     GROUP BY  u.user_id,
               u.name
     ORDER BY u.user_id,u.name

   )
   SELECT 
     results
   FROM great_user gu
   WHERE cnt = (SELECT MAX(cnt) FROM great_user gu1 )
   ORDER BY results
   LIMIT 1 
)
   UNION 
(
   WITH  great_movie AS (
  
      SELECT
         m.title AS results,
         AVG(rating) AS average_rating
      FROM Movies m
      JOIN MovieRating mr 
      ON m.movie_id = mr.movie_id
      WHERE created_at BETWEEN '2020-02-01' AND '2020-02-29' 
      GROUP BY m.title
   )
   SELECT
      results 
   FROM great_movie gm1
   WHERE average_rating = (SELECT MAX(average_rating) FROM great_movie gm2 )
   ORDER BY results
   LIMIT 1 

)


   
    
  


