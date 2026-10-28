/*
1907 Count Salary Categories


Table: Accounts
+-------------+------+
| Column Name | Type |
+-------------+------+
| account_id  | int  |
| income      | int  |
+-------------+------+
account_id is the primary key (column with unique values) for this table.
Each row contains information about the monthly income for one bank account.
 

Write a solution to calculate the number of bank accounts for each salary category. The salary categories are:

"Low Salary": All the salaries strictly less than $20000.
"Average Salary": All the salaries in the inclusive range [$20000, $50000].
"High Salary": All the salaries strictly greater than $50000.
The result table must contain all three categories. If there are no accounts in a category, return 0.

Return the result table in any order.

The result format is in the following example.

 

Example 1:

Input: 
Accounts table:
+------------+--------+
| account_id | income |
+------------+--------+
| 3          | 108939 |
| 2          | 12747  |
| 8          | 87709  |
| 6          | 91796  |
+------------+--------+
Output: 
+----------------+----------------+
| category       | accounts_count |
+----------------+----------------+
| Low Salary     | 1              |
| Average Salary | 0              |
| High Salary    | 3              |
+----------------+----------------+
Explanation: 
Low Salary: Account 2.
Average Salary: No accounts.
High Salary: Accounts 3, 6, and 8.
*/

DROP TABLE IF EXISTS Accounts CASCADE;



CREATE TABLE Accounts (
    account_id INT PRIMARY KEY,
    income INT
);

INSERT INTO Accounts (account_id, income) VALUES
(3, 108939),
(2, 12747),
(8, 87709),
(6, 91796);



 -- ### Solution CTE 1   

WITH categories AS (
    SELECT 'Low Salary'     AS category
    UNION ALL
    SELECT 'Average Salary' AS category
    UNION ALL
    SELECT 'High Salary'    AS category
),  

 account_category AS (
 SELECT 
      CASE 
            WHEN income < 20000                THEN 'Low Salary'
            WHEN income BETWEEN 20000 AND 50000 THEN 'Average Salary'
            WHEN income > 50000                THEN 'High Salary'
        END AS category,
        account_id
 FROM accounts a  
)
    SELECT c.category,
           COUNT(ac.account_id) AS accounts_count
    FROM   categories c
    LEFT JOIN account_category ac
    ON ac.category = c.category
    GROUP BY c.category



    
  -- ### Solution 2

WITH categories AS (
    SELECT 'Low Salary'     AS category
    UNION ALL
    SELECT 'Average Salary' AS category
    UNION ALL
    SELECT 'High Salary'    AS category
)
SELECT 
    c.category,
    COUNT(a.category) AS accounts_count
FROM categories c
LEFT JOIN (
    SELECT 
        CASE 
            WHEN income < 20000                THEN 'Low Salary'
            WHEN income BETWEEN 20000 AND 50000 THEN 'Average Salary'
            WHEN income > 50000                THEN 'High Salary'
        END AS category
    FROM Accounts 
) a ON c.category = a.category
GROUP BY c.category;    





