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