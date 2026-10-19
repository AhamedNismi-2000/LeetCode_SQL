/*
184. Department Highest Salary


Table: Employee
+--------------+---------+
| Column Name  | Type    |
+--------------+---------+
| id           | int     |
| name         | varchar |
| salary       | int     |
| departmentId | int     |
+--------------+---------+
id is the primary key (column with unique values) for this table.
departmentId is a foreign key (reference columns) of the ID from the Department table.
Each row of this table indicates the ID, name, and salary of an employee. It also contains the ID of their department.
 

Table: Department

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| name        | varchar |
+-------------+---------+
id is the primary key (column with unique values) for this table. It is guaranteed that department name is not NULL.
Each row of this table indicates the ID of a department and its name.
 

Write a solution to find employees who have the highest salary in each of the departments.

Return the result table in any order.

The result format is in the following example.

 

Example 1:

Input: 
Employee table:
+----+-------+--------+--------------+
| id | name  | salary | departmentId |
+----+-------+--------+--------------+
| 1  | Joe   | 70000  | 1            |
| 2  | Jim   | 90000  | 1            |
| 3  | Henry | 80000  | 2            |
| 4  | Sam   | 60000  | 2            |
| 5  | Max   | 90000  | 1            |
+----+-------+--------+--------------+
Department table:
+----+-------+
| id | name  |
+----+-------+
| 1  | IT    |
| 2  | Sales |
+----+-------+
Output: 
+------------+----------+--------+
| Department | Employee | Salary |
+------------+----------+--------+
| IT         | Jim      | 90000  |
| Sales      | Henry    | 80000  |
| IT         | Max      | 90000  |
+------------+----------+--------+
Explanation: Max and Jim both have the highest salary in the IT department and Henry has the highest salary in the Sales department.

*/







DROP TABLE IF EXISTS Employee , Department CASCADE ;

CREATE TABLE Department (
    id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Employee (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    salary INT,
    departmentId INT,
    FOREIGN KEY (departmentId) REFERENCES Department(id)
);

INSERT INTO Department (id, name) VALUES
(1, 'IT'),
(2, 'Sales');


 
  -- ### Solution 1 
   
       WITH max_salary AS (
        SELECT 
            e.name AS Employee,
            e.salary AS Salary,
            d.name AS Department,
            MAX(e.salary) OVER (PARTITION BY e.departmentId) AS max
        FROM Employee e
        JOIN Department d ON e.departmentId = d.id
    )
    SELECT Employee, Department, Salary
    FROM max_salary 
    WHERE Salary = max;


-- ### Solution 2

    WITH max_salary AS (
        SELECT departmentId,
            MAX(salary) AS max 
        FROM employee
    GROUP BY departmentId 
    
    )
    SELECT  d.name,
            e.name,
            max
    FROM employee e 
    JOIN department d 
    ON e.departmentId = d.id 
    JOIN max_salary ms 
    ON   e.departmentId = ms.departmentId
    WHERE e.salary = ms.max 
            

    --- Solution 3 


       WITH max AS (
    SELECT 
        d.id,
        d.name AS department,
        MAX(salary) AS salary
    FROM employee e 
    JOIN Department d 
    ON e.departmentId = d.id 
    GROUP BY d.name ,d.id
 )
    SELECT 
        department,
        e.name,
        e.salary
    FROM max m
    JOIN employee e 
    ON m.id = e.departmentId AND m.salary = e.salary


    --- Solution 4 


     SELECT 
        d.name AS  Department,
        t.name AS Employee,
        t.salary 
 FROM (
  SELECT 
        departmentid,
        name,
        salary,
        RANK() OVER(PARTITION BY departmentId ORDER BY salary DESC) AS rnk
  FROM employee e 
 ) AS t
 JOIN department d 
 ON   d.id = t.departmentId
 WHERE rnk = 1 
        
