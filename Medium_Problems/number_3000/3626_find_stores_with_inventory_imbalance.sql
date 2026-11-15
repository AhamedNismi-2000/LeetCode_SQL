/*
3626 Find Stores with Inventory Imbalance


Table: stores
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| store_id    | int     |
| store_name  | varchar |
| location    | varchar |
+-------------+---------+
store_id is the unique identifier for this table.
Each row contains information about a store and its location.
Table: inventory

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| inventory_id| int     |
| store_id    | int     |
| product_name| varchar |
| quantity    | int     |
| price       | decimal |
+-------------+---------+
inventory_id is the unique identifier for this table.
Each row represents the inventory of a specific product at a specific store.
Write a solution to find stores that have inventory imbalance - 
stores where the most expensive product has lower stock than the cheapest product.

For each store, identify the most expensive product (highest price) and its quantity
For each store, identify the cheapest product (lowest price) and its quantity
A store has inventory imbalance if the most expensive product's quantity is less than the cheapest product's quantity
Calculate the imbalance ratio as (cheapest_quantity / most_expensive_quantity)
Round the imbalance ratio to 2 decimal places
Only include stores that have at least 3 different products
Return the result table ordered by imbalance ratio in descending order, then by store name in ascending order.

The result format is in the following example.

 

Example:

Input:

stores table:

+----------+----------------+-------------+
| store_id | store_name     | location    |
+----------+----------------+-------------+
| 1        | Downtown Tech  | New York    |
| 2        | Suburb Mall    | Chicago     |
| 3        | City Center    | Los Angeles |
| 4        | Corner Shop    | Miami       |
| 5        | Plaza Store    | Seattle     |
+----------+----------------+-------------+
inventory table:

+--------------+----------+--------------+----------+--------+
| inventory_id | store_id | product_name | quantity | price  |
+--------------+----------+--------------+----------+--------+
| 1            | 1        | Laptop       | 5        | 999.99 |
| 2            | 1        | Mouse        | 50       | 19.99  |
| 3            | 1        | Keyboard     | 25       | 79.99  |
| 4            | 1        | Monitor      | 15       | 299.99 |
| 5            | 2        | Phone        | 3        | 699.99 |
| 6            | 2        | Charger      | 100      | 25.99  |
| 7            | 2        | Case         | 75       | 15.99  |
| 8            | 2        | Headphones   | 20       | 149.99 |
| 9            | 3        | Tablet       | 2        | 499.99 |
| 10           | 3        | Stylus       | 80       | 29.99  |
| 11           | 3        | Cover        | 60       | 39.99  |
| 12           | 4        | Watch        | 10       | 299.99 |
| 13           | 4        | Band         | 25       | 49.99  |
| 14           | 5        | Camera       | 8        | 599.99 |
| 15           | 5        | Lens         | 12       | 199.99 |
+--------------+----------+--------------+----------+--------+
Output:

+----------+----------------+-------------+------------------+--------------------+------------------+
| store_id | store_name     | location    | most_exp_product | cheapest_product   | imbalance_ratio  |
+----------+----------------+-------------+------------------+--------------------+------------------+
| 3        | City Center    | Los Angeles | Tablet           | Stylus             | 40.00            |
| 1        | Downtown Tech  | New York    | Laptop           | Mouse              | 10.00            |
| 2        | Suburb Mall    | Chicago     | Phone            | Case               | 25.00            |
+----------+----------------+-------------+------------------+--------------------+------------------+
Explanation:

Downtown Tech (store_id = 1):
Most expensive product: Laptop ($999.99) with quantity 5
Cheapest product: Mouse ($19.99) with quantity 50
Inventory imbalance: 5 < 50 (expensive product has lower stock)
Imbalance ratio: 50 / 5 = 10.00
Has 4 products (≥ 3), so qualifies
Suburb Mall (store_id = 2):
Most expensive product: Phone ($699.99) with quantity 3
Cheapest product: Case ($15.99) with quantity 75
Inventory imbalance: 3 < 75 (expensive product has lower stock)
Imbalance ratio: 75 / 3 = 25.00
Has 4 products (≥ 3), so qualifies
City Center (store_id = 3):
Most expensive product: Tablet ($499.99) with quantity 2
Cheapest product: Stylus ($29.99) with quantity 80
Inventory imbalance: 2 < 80 (expensive product has lower stock)
Imbalance ratio: 80 / 2 = 40.00
Has 3 products (≥ 3), so qualifies
Stores not included:
Corner Shop (store_id = 4): Only has 2 products (Watch, Band) - doesn't meet minimum 3 products requirement
Plaza Store (store_id = 5): Only has 2 products (Camera, Lens) - doesn't meet minimum 3 products requirement
The Results table is ordered by imbalance ratio in descending order, then by store name in ascending order
*/

 DROP TABLE IF EXISTS Stores,Inventory CASCADE;


CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255),
    location VARCHAR(255)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    store_id INT,
    product_name VARCHAR(255),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (store_id) REFERENCES stores(store_id)
);

INSERT INTO stores (store_id, store_name, location) VALUES
(1, 'Downtown Tech', 'New York'),
(2, 'Suburb Mall', 'Chicago'),
(3, 'City Center', 'Los Angeles'),
(4, 'Corner Shop', 'Miami'),
(5, 'Plaza Store', 'Seattle');


INSERT INTO inventory (inventory_id, store_id, product_name, quantity, price) VALUES
(1, 1, 'Laptop', 5, 999.99),
(2, 1, 'Mouse', 50, 19.99),
(3, 1, 'Keyboard', 25, 79.99),
(4, 1, 'Monitor', 15, 299.99),
(5, 2, 'Phone', 3, 699.99),
(6, 2, 'Charger', 100, 25.99),
(7, 2, 'Case', 75, 15.99),
(8, 2, 'Headphones', 20, 149.99),
(9, 3, 'Tablet', 2, 499.99),
(10, 3, 'Stylus', 80, 29.99),
(11, 3, 'Cover', 60, 39.99),
(12, 4, 'Watch', 10, 299.99),
(13, 4, 'Band', 25, 49.99),
(14, 5, 'Camera', 8, 599.99),
(15, 5, 'Lens', 12, 199.99);


-- ### Soluion 1 

    WITH different_products AS (
    SELECT 
        s.store_id,
        s.store_name,
        s.location
    FROM Stores s
    JOIN Inventory i
    ON s.store_id = i.store_id
    GROUP BY s.store_id,s.store_name,s.location
    HAVING COUNT(DISTINCT i.product_name) >= 3
    )
    SELECT 
         store_id,
         store_name,
         location,
        MAX(CASE WHEN exp = 1 THEN product_name END)  most_exp_product,
        MAX(CASE WHEN cheap = 1 THEN product_name END) cheap_product,
        ROUND(MAX(CASE WHEN cheap = 1 THEN quantity END) / MAX(CASE WHEN exp = 1 THEN quantity END),2) AS imbalance_ratio

    FROM (
       SELECT 
            dp.store_id,
            dp.store_name,
            dp.location,
            i.price,
            i.quantity,
            i.product_name,
          ROW_NUMBER() OVER (PARTITION BY i.store_id ORDER BY price DESC) AS exp,
          ROW_NUMBER() OVER (PARTITION BY i.store_id ORDER BY price ) AS cheap 
       FROM different_products dp
       JOIN inventory  i
       ON i.store_id = dp.store_id 
    ) t 
   GROUP BY  store_id,
         store_name,
         location
   HAVING 
MAX(CASE WHEN exp = 1 THEN quantity END)
<
MAX(CASE WHEN cheap = 1 THEN quantity END)      
   ORDER BY  imbalance_ratio DESC , store_name  



--- Solution 2 

    WITH category AS (
    SELECT
        store_id,
        product_name,
        quantity,
        price,
        RANK() OVER(PARTITION BY store_id ORDER BY price ) AS cheapest_product,
        RANK() OVER(PARTITION BY store_id ORDER BY price DESC ) AS most_exp_product
    FROM Inventory   
    ) ,
    unique_products AS (
        
        SELECT 
        store_id,
        COUNT(DISTINCT product_name) AS different 
        FROM Inventory 
        GROUP BY store_id
        HAVING COUNT(DISTINCT product_name) >=3 
    
    )
    SELECT 
    u.store_id,
    s.store_name,
    s.location,
    MAX(CASE WHEN c.most_exp_product = 1 THEN product_name END ) AS most_exp_product,
    MAX(CASE WHEN c.cheapest_product = 1 THEN product_name END ) AS cheapest_product,
    ROUND(MAX(CASE WHEN c.cheapest_product = 1 THEN quantity END ) / 
    MAX(CASE WHEN c.most_exp_product = 1 THEN quantity END ),2) AS imbalance_ratio
    FROM category c
    JOIN unique_products u
    ON c.store_id = u.store_id
    JOIN stores s 
    ON s.store_id = u.store_id
    GROUP BY   u.store_id,
               s.store_name,
               s.location
    HAVING            
        MAX(CASE WHEN c.cheapest_product = 1 THEN quantity END )  > MAX(CASE WHEN c.most_exp_product = 1 THEN quantity END ) 
    ORDER BY  imbalance_ratio DESC , store_name    