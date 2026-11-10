/*
3580 Find Consistently Improving Employees



Table: employees
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| employee_id | int     |
| name        | varchar |
+-------------+---------+
employee_id is the unique identifier for this table.
Each row contains information about an employee.
Table: performance_reviews

+-------------+------+
| Column Name | Type |
+-------------+------+
| review_id   | int  |
| employee_id | int  |
| review_date | date |
| rating      | int  |
+-------------+------+
review_id is the unique identifier for this table.
Each row represents a performance review for an employee. The rating is on a scale of 1-5 where 5 is excellent and 1 is poor.
Write a solution to find employees who have consistently improved their performance over their last three reviews.

An employee must have at least 3 review to be considered
The employee's last 3 reviews must show strictly increasing ratings (each review better than the previous)
Use the most recent 3 reviews based on review_date for each employee
Calculate the improvement score as the difference between the latest rating and the earliest rating among the last 3 reviews
Return the result table ordered by improvement score in descending order, then by name in ascending order.

The result format is in the following example.

 

Example:

Input:

employees table:

+-------------+----------------+
| employee_id | name           |
+-------------+----------------+
| 1           | Alice Johnson  |
| 2           | Bob Smith      |
| 3           | Carol Davis    |
| 4           | David Wilson   |
| 5           | Emma Brown     |
+-------------+----------------+
performance_reviews table:

+-----------+-------------+-------------+--------+
| review_id | employee_id | review_date | rating |
+-----------+-------------+-------------+--------+
| 1         | 1           | 2023-01-15  | 2      |
| 2         | 1           | 2023-04-15  | 3      |
| 3         | 1           | 2023-07-15  | 4      |
| 4         | 1           | 2023-10-15  | 5      |
| 5         | 2           | 2023-02-01  | 3      |
| 6         | 2           | 2023-05-01  | 2      |
| 7         | 2           | 2023-08-01  | 4      |
| 8         | 2           | 2023-11-01  | 5      |
| 9         | 3           | 2023-03-10  | 1      |
| 10        | 3           | 2023-06-10  | 2      |
| 11        | 3           | 2023-09-10  | 3      |
| 12        | 3           | 2023-12-10  | 4      |
| 13        | 4           | 2023-01-20  | 4      |
| 14        | 4           | 2023-04-20  | 4      |
| 15        | 4           | 2023-07-20  | 4      |
| 16        | 5           | 2023-02-15  | 3      |
| 17        | 5           | 2023-05-15  | 2      |
+-----------+-------------+-------------+--------+
Output:

+-------------+----------------+-------------------+
| employee_id | name           | improvement_score |
+-------------+----------------+-------------------+
| 2           | Bob Smith      | 3                 |
| 1           | Alice Johnson  | 2                 |
| 3           | Carol Davis    | 2                 |
+-------------+----------------+-------------------+
Explanation:

Alice Johnson (employee_id = 1):
Has 4 reviews with ratings: 2, 3, 4, 5
Last 3 reviews (by date): 2023-04-15 (3), 2023-07-15 (4), 2023-10-15 (5)
Ratings are strictly increasing: 3 → 4 → 5
Improvement score: 5 - 3 = 2
Carol Davis (employee_id = 3):
Has 4 reviews with ratings: 1, 2, 3, 4
Last 3 reviews (by date): 2023-06-10 (2), 2023-09-10 (3), 2023-12-10 (4)
Ratings are strictly increasing: 2 → 3 → 4
Improvement score: 4 - 2 = 2
Bob Smith (employee_id = 2):
Has 4 reviews with ratings: 3, 2, 4, 5
Last 3 reviews (by date): 2023-05-01 (2), 2023-08-01 (4), 2023-11-01 (5)
Ratings are strictly increasing: 2 → 4 → 5
Improvement score: 5 - 2 = 3
Employees not included:
David Wilson (employee_id = 4): Last 3 reviews are all 4 (no improvement)
Emma Brown (employee_id = 5): Only has 2 reviews (needs at least 3)
The output table is ordered by improvement_score in descending order, then by name in ascending order.


*/
DROP TABLE IF EXISTS employee,performance_reviews CASCADE
  







CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(255)
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    rating INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_id, name)
VALUES
    (1, 'Alice Johnson'),
    (2, 'Bob Smith'),
    (3, 'Carol Davis'),
    (4, 'David Wilson'),
    (5, 'Emma Brown');

INSERT INTO performance_reviews (review_id, employee_id, review_date, rating) VALUES
(1, 1, '2023-01-15', 2),
(2, 1, '2023-04-15', 3),
(3, 1, '2023-07-15', 4),
(4, 1, '2023-10-15', 5),
(5, 2, '2023-02-01', 3),
(6, 2, '2023-05-01', 2),
(7, 2, '2023-08-01', 4),
(8, 2, '2023-11-01', 5),
(9, 3, '2023-03-10', 1),
(10, 3, '2023-06-10', 2),
(11, 3, '2023-09-10', 3),
(12, 3, '2023-12-10', 4),
(13, 4, '2023-01-20', 4),
(14, 4, '2023-04-20', 4),
(15, 4, '2023-07-20', 4),
(16, 5, '2023-02-15', 3),
(17, 5, '2023-05-15', 2);



  ---###  Solution 1
  
 WITH  eligible AS ( 
    SELECT 
        employee_id,
        review_date,
        rating,
        ROW_NUMBER() OVER(PARTITION BY employee_id ORDER BY review_date DESC ) AS rn
    FROM performance_reviews

    ), eliminate AS (

    SELECT 
        *,
        LAG(rating) OVER (PARTITION BY employee_id ORDER BY review_date) AS prev_rating
    FROM eligible 
    WHERE rn <= 3 

    ), top_3 AS (
            SELECT 
            *
            FROM eliminate e
            WHERE rating > prev_rating  OR prev_rating IS NULL 
            
    ), lastt AS (
            SELECT 
            employee_id
            FROM top_3
            GROUP BY employee_id
            HAVING COUNT(*) >=3 
    )
            SELECT 
                t.employee_id,
                e.name,
                MAX(t.rating) - MIN(t.rating) AS improvement_score
            FROM top_3 t
            JOIN lastt l
            ON t.employee_id = l.employee_id  
            JOIN employees e 
            ON e.employee_id = l.employee_id
            GROUP BY t.employee_id,e.name
            ORDER BY improvement_score DESC , e.name 
       


 --- ### Solution 2 

    WITH eligible_emp AS (
        SELECT 
            pr.employee_id,
            COUNT(pr.employee_id) AS total_review
        FROM performance_reviews pr
        GROUP BY  pr.employee_id
        HAVING COUNT(pr.employee_id) >= 3
    ),
    recent_reviews AS (
        SELECT *
        FROM (
            SELECT 
                pr.*,
                ROW_NUMBER() OVER ( PARTITION BY pr.employee_id ORDER BY pr.review_date DESC) AS rn
            FROM performance_reviews pr
        ) t
        WHERE rn <= 3
    ),

    ordered_reviews AS (
        SELECT 
            rr.employee_id,
            rr.rating,
            rr.review_date,
            LAG(rr.rating) OVER ( PARTITION BY rr.employee_id  ORDER BY rr.review_date
            ) AS prev_rating
        FROM recent_reviews rr
    ),

    improvement AS (
        SELECT
            employee_id,
            MAX(rating) - MIN(rating) AS improvement_score,
            MIN(CASE 
                WHEN prev_rating IS NULL THEN 1
                WHEN rating > prev_rating THEN 1
                ELSE 0
            END) AS is_increasing
        FROM ordered_reviews
        GROUP BY employee_id
    )

    SELECT 
        e.employee_id,
        e.name,
        i.improvement_score
    FROM employees e 
    JOIN improvement i
        ON e.employee_id = i.employee_id
    WHERE i.is_increasing = 1
    ORDER BY i.improvement_score DESC, e.name ASC;


--- ### Solution 3 
 

    WITH ranked_reviews AS (
    SELECT * 
    FROM (
        SELECT *,
            ROW_NUMBER() OVER (PARTITION BY employee_id ORDER BY review_date DESC) AS rn
        FROM performance_reviews
    ) ranked_reviews
    WHERE rn <= 3
),

ranked_reviewed AS (
    SELECT 
        employee_id,
        COUNT(*) AS review_cont,
        MAX(CASE WHEN rn = 1 THEN rating END) AS rn1,
        MAX(CASE WHEN rn = 2 THEN rating END) AS rn2,
        MAX(CASE WHEN rn = 3 THEN rating END) AS rn3
    FROM ranked_reviews
    GROUP BY employee_id
)

    SELECT 
        rr.employee_id,
        e.name,
        (rr.rn1 - rr.rn3) AS improvement_score
    FROM ranked_reviewed rr
    JOIN employees e 
        ON rr.employee_id = e.employee_id
    WHERE rr.review_cont >= 3 
    AND rn1 > rn2 
    AND rn2 > rn3
    ORDER BY improvement_score DESC, e.name ASC;




