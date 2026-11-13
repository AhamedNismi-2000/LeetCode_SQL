/*
3601 Find Drivers with Improved Fuel Efficiency



Table: drivers
+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| driver_id   | int     |
| driver_name | varchar |
+-------------+---------+
driver_id is the unique identifier for this table.
Each row contains information about a driver.
Table: trips

+---------------+---------+
| Column Name   | Type    |
+---------------+---------+
| trip_id       | int     |
| driver_id     | int     |
| trip_date     | date    |
| distance_km   | decimal |
| fuel_consumed | decimal |
+---------------+---------+
trip_id is the unique identifier for this table.
Each row represents a trip made by a driver, including the distance traveled and fuel consumed for that trip.
Write a solution to find drivers whose fuel efficiency 
has improved by comparing their average fuel efficiency in the first half of the year with the second half of the year.

Calculate fuel efficiency as distance_km / fuel_consumed for each trip
First half: January to June, Second half: July to December
Only include drivers who have trips in both halves of the year
Calculate the efficiency improvement as (second_half_avg - first_half_avg)
Round all results to 2 decimal places
Return the result table ordered by efficiency improvement in descending order, then by driver name in ascending order.

The result format is in the following example.

 

Example:

Input:

drivers table:

+-----------+---------------+
| driver_id | driver_name   |
+-----------+---------------+
| 1         | Alice Johnson |
| 2         | Bob Smith     |
| 3         | Carol Davis   |
| 4         | David Wilson  |
| 5         | Emma Brown    |
+-----------+---------------+
trips table:

+---------+-----------+------------+-------------+---------------+
| trip_id | driver_id | trip_date  | distance_km | fuel_consumed |
+---------+-----------+------------+-------------+---------------+
| 1       | 1         | 2023-02-15 | 120.5       | 10.2          |
| 2       | 1         | 2023-03-20 | 200.0       | 16.5          |
| 3       | 1         | 2023-08-10 | 150.0       | 11.0          |
| 4       | 1         | 2023-09-25 | 180.0       | 12.5          |
| 5       | 2         | 2023-01-10 | 100.0       | 9.0           |
| 6       | 2         | 2023-04-15 | 250.0       | 22.0          |
| 7       | 2         | 2023-10-05 | 200.0       | 15.0          |
| 8       | 3         | 2023-03-12 | 80.0        | 8.5           |
| 9       | 3         | 2023-05-18 | 90.0        | 9.2           |
| 10      | 4         | 2023-07-22 | 160.0       | 12.8          |
| 11      | 4         | 2023-11-30 | 140.0       | 11.0          |
| 12      | 5         | 2023-02-28 | 110.0       | 11.5          |
+---------+-----------+------------+-------------+---------------+
Output:

+-----------+---------------+------------------+-------------------+------------------------+
| driver_id | driver_name   | first_half_avg   | second_half_avg   | efficiency_improvement |
+-----------+---------------+------------------+-------------------+------------------------+
| 2         | Bob Smith     | 11.24            | 13.33             | 2.10                   |
| 1         | Alice Johnson | 11.97            | 14.02             | 2.05                   |
+-----------+---------------+------------------+-------------------+------------------------+
Explanation:

Alice Johnson (driver_id = 1):
First half trips (Jan-Jun): Feb 15 (120.5/10.2 = 11.81), Mar 20 (200.0/16.5 = 12.12)
First half average efficiency: (11.81 + 12.12) / 2 = 11.97
Second half trips (Jul-Dec): Aug 10 (150.0/11.0 = 13.64), Sep 25 (180.0/12.5 = 14.40)
Second half average efficiency: (13.64 + 14.40) / 2 = 14.02
Efficiency improvement: 14.02 - 11.97 = 2.05
Bob Smith (driver_id = 2):
First half trips: Jan 10 (100.0/9.0 = 11.11), Apr 15 (250.0/22.0 = 11.36)
First half average efficiency: (11.11 + 11.36) / 2 = 11.24
Second half trips: Oct 5 (200.0/15.0 = 13.33)
Second half average efficiency: 13.33
Efficiency improvement: 13.33 - 11.24 = 2.10 (rounded to 2 decimal places)
Drivers not included:
Carol Davis (driver_id = 3): Only has trips in first half (Mar, May)
David Wilson (driver_id = 4): Only has trips in second half (Jul, Nov)
Emma Brown (driver_id = 5): Only has trips in first half (Feb)
The output table is ordered by efficiency improvement in descending order then by name in ascending order.





*/
  DROP TABLE IF EXISTS Drivers,Trips CASCADE;




    CREATE TABLE drivers (
        driver_id INT PRIMARY KEY,
        driver_name VARCHAR(255)
    );

    CREATE TABLE trips (
        trip_id INT PRIMARY KEY,
        driver_id INT,
        trip_date DATE,
        distance_km DECIMAL(10,2),
        fuel_consumed DECIMAL(10,2),
        FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
    );

    INSERT INTO drivers (driver_id, driver_name) VALUES
    (1, 'Alice Johnson'),
    (2, 'Bob Smith'),
    (3, 'Carol Davis'),
    (4, 'David Wilson'),
    (5, 'Emma Brown');

    INSERT INTO trips (trip_id, driver_id, trip_date, distance_km, fuel_consumed) VALUES
    (1, 1, '2023-02-15', 120.5, 10.2),
    (2, 1, '2023-03-20', 200.0, 16.5),
    (3, 1, '2023-08-10', 150.0, 11.0),
    (4, 1, '2023-09-25', 180.0, 12.5),
    (5, 2, '2023-01-10', 100.0, 9.0),
    (6, 2, '2023-04-15', 250.0, 22.0),
    (7, 2, '2023-10-05', 200.0, 15.0),
    (8, 3, '2023-03-12', 80.0, 8.5),
    (9, 3, '2023-05-18', 90.0, 9.2),
    (10, 4, '2023-07-22', 160.0, 12.8),
    (11, 4, '2023-11-30', 140.0, 11.0),
    (12, 5, '2023-02-28', 110.0, 11.5);

    ---### Solution 1


      WITH both_halves AS (
       SELECT 
          driver_id,
          ROUND(AVG(CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 1 AND 6 THEN  distance_km/fuel_consumed END),2) AS first,
          ROUND(AVG(CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 7 AND 12 THEN distance_km/fuel_consumed END),2) AS second
         FROM trips 
         GROUP BY  driver_id
  )
    SELECT 
       b.driver_id,
       d.driver_name,
       b.first,
       b.second,
       (b.second - b.first) AS efficiency_improvement
    FROM both_halves b 
    JOIN  drivers d   
    ON b.driver_id = d.driver_id
    WHERE b.first IS NOT NULL AND b.second IS NOT NULL
    AND b.second > b.first
    

    --- Solution 2 

    WITH both_halves AS (
         SELECT 
          driver_id,
            CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 1 AND 6 THEN  distance_km END AS first_dist,
            CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 1 AND 6 THEN  fuel_consumed END AS first_fuel,
            CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 7 AND 12 THEN distance_km END AS second_dist,
            CASE WHEN EXTRACT(MONTH FROM trip_date ) BETWEEN 7 AND 12 THEN fuel_consumed END AS second_fuel
         FROM trips  
    ) , shortlist AS (
    SELECT 
        driver_id,
        ROUND(AVG(first_dist/first_fuel),2) AS first_half_avg,
        ROUND(AVG(second_dist/second_fuel),2) AS second_half_avg,
        ROUND(AVG(second_dist/second_fuel),2) -  ROUND(AVG(first_dist/first_fuel),2) AS efficiency_improvement
    FROM both_halves
    GROUP BY driver_id
    )
    SELECT 
        s.driver_id,
        d.driver_name,
        s.first_half_avg,
        s.second_half_avg,
        s.efficiency_improvement
    FROM shortlist s
    JOIN Drivers d 
    ON s.driver_id = d.driver_id
    WHERE efficiency_improvement IS NOT NULL 
    AND s.second_half_avg > s.first_half_avg
    ORDER BY efficiency_improvement DESC , driver_name ASC


    --- Solutiom 3 

    WITH good_driver AS (
    SELECT 
        t.trip_id, 
        t.driver_id, 
        t.trip_date, 
        t.distance_km, 
        t.fuel_consumed,
        d.driver_name,
        CASE WHEN EXTRACT(MONTH FROM trip_date) BETWEEN 1 AND 6 THEN 'First Half' 
             ELSE 'Second Half' END AS half_year 
    FROM Trips t
    JOIN Drivers d ON t.driver_id = d.driver_id 
    )
    SELECT 
        driver_id,
        driver_name,
        first_half_avg,
        second_half_avg,
        ROUND(second_half_avg - first_half_avg ,2) AS efficiency_improvement   
    FROM (
        SELECT  
            driver_id,
            driver_name,
            ROUND(AVG(CASE WHEN half_year = 'First Half'  THEN   distance_km/fuel_consumed  END),2) AS first_half_avg,
            ROUND(AVG(CASE WHEN half_year = 'Second Half' THEN  distance_km/fuel_consumed  END ),2) AS second_half_avg 
        FROM good_driver
        GROUP BY  driver_id,driver_name 
        HAVING COUNT(DISTINCT half_year) = 2
    ) temp
    ORDER BY efficiency_improvement DESC , driver_name ASC


    ---### Solution 4 

    WITH good_driver AS (
    SELECT 
        t.trip_id, 
        t.driver_id, 
        t.trip_date, 
        t.distance_km, 
        t.fuel_consumed,
        d.driver_name,
        CASE WHEN EXTRACT(MONTH FROM trip_date) BETWEEN 1 AND 6 THEN 'First Half' 
             ELSE 'Second Half' END AS half_year 
    FROM Trips t
    JOIN Drivers d ON t.driver_id = d.driver_id 
    )
    SELECT 
        driver_id,
        driver_name,
        first_half_avg,
        second_half_avg,
        ROUND(second_half_avg - first_half_avg ,2) AS efficiency_improvement     
    FROM (
        SELECT  
            driver_id,
            driver_name,
            ROUND(AVG(CASE WHEN half_year = 'First Half'  THEN   distance_km/fuel_consumed  END),2) AS first_half_avg,
            ROUND(AVG(CASE WHEN half_year = 'Second Half' THEN  distance_km/fuel_consumed  END ),2) AS second_half_avg 
        FROM good_driver
        GROUP BY  driver_id,driver_name 
    ) temp
    WHERE  ROUND(second_half_avg - first_half_avg ,2) IS NOT NULL AND second_half_avg > first_half_avg
    ORDER BY efficiency_improvement DESC , driver_name ASC



    --- ### Solution Leetcode 
 
 WITH good_driver AS (
    SELECT 
        t.driver_id,
        CASE 
            WHEN EXTRACT(MONTH FROM t.trip_date) BETWEEN 1 AND 6 THEN 'First Half'
            ELSE 'Second Half'
        END AS half_year,
        t.distance_km,
        t.fuel_consumed
    FROM Trips t
 
),
 temp AS (
    SELECT  
        driver_id,
        AVG(CASE 
            WHEN half_year = 'First Half' 
            THEN distance_km / fuel_consumed 
        END) AS first_half_avg,
        
        AVG(CASE 
            WHEN half_year = 'Second Half' 
            THEN distance_km / fuel_consumed 
        END) AS second_half_avg
    FROM good_driver
    GROUP BY driver_id
    HAVING COUNT(DISTINCT half_year) = 2
)
SELECT 
    t.driver_id,
    d.driver_name,
    ROUND(first_half_avg, 2) AS first_half_avg,
    ROUND(second_half_avg, 2) AS second_half_avg,
    ROUND(second_half_avg - first_half_avg, 2) AS efficiency_improvement
FROM temp t
JOIN drivers d
ON t.driver_id = d.driver_id
WHERE second_half_avg > first_half_avg
ORDER BY efficiency_improvement DESC, driver_name ASC;3






     
