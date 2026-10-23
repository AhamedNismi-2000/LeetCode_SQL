/*
1174 Immediate Food Delivery II


Table: Delivery
+-----------------------------+---------+
| Column Name                 | Type    |
+-----------------------------+---------+
| delivery_id                 | int     |
| customer_id                 | int     |
| order_date                  | date    |
| customer_pref_delivery_date | date    |
+-----------------------------+---------+
delivery_id is the column of unique values of this table.
The table holds information about food delivery to customers that make orders 
at some date and specify a preferred delivery date (on the same order date or after it).
 

If the customer's preferred delivery date is the same as the order date, 
then the order is called immediate; otherwise, it is called scheduled.

The first order of a customer is the order with the earliest order date that the customer made. 
It is guaranteed that a customer has precisely one first order.

Write a solution to find the percentage of immediate orders in the first orders of all customers, 
rounded to 2 decimal places.

The result format is in the following example.

 

Example 1:

Input: 
Delivery table:
+-------------+-------------+------------+-----------------------------+
| delivery_id | customer_id | order_date | customer_pref_delivery_date |
+-------------+-------------+------------+-----------------------------+
| 1           | 1           | 2019-08-01 | 2019-08-02                  |
| 2           | 2           | 2019-08-02 | 2019-08-02                  |
| 3           | 1           | 2019-08-11 | 2019-08-12                  |
| 4           | 3           | 2019-08-24 | 2019-08-24                  |
| 5           | 3           | 2019-08-21 | 2019-08-22                  |
| 6           | 2           | 2019-08-11 | 2019-08-13                  |
| 7           | 4           | 2019-08-09 | 2019-08-09                  |
+-------------+-------------+------------+-----------------------------+
Output: 
+----------------------+
| immediate_percentage |
+----------------------+
| 50.00                |
+----------------------+
Explanation: 
The customer id 1 has a first order with delivery id 1 and it is scheduled.
The customer id 2 has a first order with delivery id 2 and it is immediate.
The customer id 3 has a first order with delivery id 5 and it is scheduled.
The customer id 4 has a first order with delivery id 7 and it is immediate.
Hence, half the customers have immediate first orders.



*/

DROP TABLE IF EXISTS Delivery CASCADE;




CREATE TABLE Delivery (
    delivery_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    customer_pref_delivery_date DATE
);

INSERT INTO Delivery (delivery_id, customer_id, order_date, customer_pref_delivery_date) VALUES
(1, 1, '2019-08-01', '2019-08-02'),
(2, 2, '2019-08-02', '2019-08-02'),
(3, 1, '2019-08-11', '2019-08-12'),
(4, 3, '2019-08-24', '2019-08-24'),
(5, 3, '2019-08-21', '2019-08-22'),
(6, 2, '2019-08-11', '2019-08-13'),
(7, 4, '2019-08-09', '2019-08-09');


-- ### Solution 1 CTE 

WITH order_rank AS (
     SELECT
         order_date,
         customer_pref_delivery_date,
         ROW_NUMBER() OVER( PARTITION BY customer_id ORDER BY order_date) AS rn
     FROM delivery
)
 SELECT 
   ROUND(
    COUNT(CASE WHEN order_date=customer_pref_delivery_date THEN 1 END )*100 /
    COUNT(*),2
   ) AS immediate_percentage
    FROM order_rank
    WHERE rn = 1 ; 


 -- ### Solution 2 

    WITH first_orders AS (
    SELECT order_date,
           customer_pref_delivery_date
    FROM delivery d1
    WHERE order_date = (
        SELECT MIN(order_date)
        FROM delivery d2
        WHERE d1.customer_id =d2.customer_id  )
       )  
    SELECT 
 ROUND(SUM(CASE 
        WHEN order_date = customer_pref_delivery_date THEN 1 
        ELSE 0 
    END) * 100 / COUNT(*),2) AS immediate_percentage
    FROM first_orders


 -- ### Solution 3 
 
    WITH immediate_order AS (
        SELECT 
            customer_id
        FROM delivery
        GROUP BY customer_id
        HAVING MIN(customer_pref_delivery_date) = MIN(order_date)
    )
    SELECT 
        ROUND(
            COUNT(customer_id) * 100.0 / (SELECT COUNT(DISTINCT customer_id) FROM delivery),
            2
        ) AS immediate_percentage

  --- Solution 4 

 WITH first_order AS (
    SELECT
        customer_id,
        MIN(order_date) AS first
    FROM Delivery
    GROUP BY customer_id
 )
 SELECT 
   COUNT(f.customer_id)::numeric /(SELECT COUNT(customer_id) FROM first_order)::numeric * 100 AS immediate_percentage
    FROM first_order f
    JOIN Delivery d  
    ON f.customer_id = d.customer_id AND 
        f.first = d.customer_pref_delivery_date
        FROM immediate_order;



  --- Solution 5 

   
    WITH find_immidiate AS (
        SELECT 
        customer_id,
        CASE WHEN MIN(order_date) = MIN(customer_pref_delivery_date) THEN 'immidiate' ELSE 'scheduled' END  AS status 
        FROM delivery    
        GROUP BY customer_id
    )
    SELECT
    COUNT(customer_id)*100.0 / ( SELECT COUNT(DISTINCT customer_id) FROM Delivery )  AS immidiate_percentage
    FROM find_immidiate
    WHERE status = 'immidiate'