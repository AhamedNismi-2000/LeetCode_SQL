/*

570. Managers with at Least 5 Direct Reports


Table: Employee
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
| department  | varchar |
| managerId   | int     |
+-------------+---------+
id is the primary key (column with unique values) for this table.
Each row of this table indicates the name of an employee, their department, and the id of their manager.
If managerId is null, then the employee does not have a manager.
No employee will be the manager of themself.
 

Write a solution to find managers with at least five direct reports.

Return the result table in any order.

The result format is in the following example.

 

Example 1:

Input: 
Employee table:
+-----+-------+------------+-----------+
| id  | name  | department | managerId |
+-----+-------+------------+-----------+
| 101 | John  | A          | null      |
| 102 | Dan   | A          | 101       |
| 103 | James | A          | 101       |
| 104 | Amy   | A          | 101       |
| 105 | Anne  | A          | 101       |
| 106 | Ron   | B          | 101       |
+-----+-------+------------+-----------+
Output: 
+------+
| name |
+------+
| John |
+------+
                                      
*/
DROP TABLE IF EXISTS Employee CASCADE;



CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    department VARCHAR(255),
    managerId INT
);

INSERT INTO Employee (id, name, department, managerId) VALUES
(101, 'John', 'A', NULL),
(102, 'Dan', 'A', 101),
(103, 'James', 'A', 101),
(104, 'Amy', 'A', 101),
(105, 'Anne', 'A', 101),
(106, 'Ron', 'B', 101);



-- ### Solution 1 

    SELECT e.name
    FROM Employee e
    JOIN Employee r ON e.id = r.managerId
    GROUP BY e.id
    HAVING COUNT(e.id) >= 5;


  -- ### Solution 2 CTE 
  
   WITH report AS (
     SELECT e1.name,
     COUNT(*) AS count
     FROM employee e1
     JOIN employee e2 
     ON  e1.id = e2.managerid
     GROUP BY e1.name
   )   
   SELECT name
   FROM report 
   WHERE count >= 5

 --- Solution 3 
  SELECT 
     e.name
  FROM (
   SELECT 
       managerId
   FROM employee
   GROUP BY managerId     --  find the manager who has with five reports 
   HAVING COUNT(*) >= 5
  ) AS t
  JOIN employee e
  ON e.id = t.managerId





















