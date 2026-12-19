USE MyDatabase;

SELECT   country,
         sum(score)
FROM     customers
GROUP BY country
HAVING   SUM(score) > 800;

SELECT *
FROM   customers;

SELECT   country,
         SUM(score) AS Total_score
FROM     customers
WHERE    score > 400
GROUP BY country
HAVING   SUM(score) > 800;

-- SELECT   country,
--          SUM(totalquantity),
--          AVG(score)
-- FROM     customers
-- GROUP BY country;
SELECT *
FROM   Sales.employees;

/*
SELECT e.firstname AS Employee,
       m.firstname AS Manager
FROM   Employees AS e
       LEFT OUTER JOIN
       Employees AS m
       ON e.manager_id = m.emp_id;
*/
CREATE TABLE emp (
    id         INT          PRIMARY KEY,
    name       VARCHAR (50) NOT NULL,
    manager_id INT         
);

SELECT *
FROM   emp;

INSERT  INTO emp
VALUES (1, 'Rahul', NULL);

INSERT  INTO emp
VALUES (2, 'Amit', 1),
       (3, 'Priya', 1),
       (4, 'Rohan', 2);

SELECT e.name AS Employee,
       m.name AS Manager
FROM   emp AS e
       LEFT OUTER JOIN
       emp AS m
       ON e.manager_id = m.id;