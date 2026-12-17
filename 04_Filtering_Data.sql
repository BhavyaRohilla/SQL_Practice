/* ==============================================================================
   SQL Filtering Data
---------------------------------------------------------------------------------
   This document provides an overview of SQL filtering techniques using WHERE
   and various operators for precise data retrieval.

   Table of Contents:
     1. COMPARISON OPERATORS
        - =, <>, >, >=, <, <=
     2. LOGICAL OPERATORS
        - AND, OR, NOT
     3. RANGE FILTERING | BETWEEN
     4. SET FILTERING | IN
     5. PATTERN MATCHING | LIKE
=================================================================================
*/
SELECT *
FROM   customers
WHERE  country = 'Germany';

SELECT *
FROM   customers
WHERE  country <> 'Germany';

SELECT *
FROM   customers
WHERE  score > 500;

SELECT *
FROM   customers
WHERE  score >= 500;

SELECT *
FROM   customers
WHERE  score < 500;

SELECT *
FROM   customers
WHERE  score <= 500;

SELECT *
FROM   customers
WHERE  country = 'USA'
       AND score > 500;

SELECT *
FROM   customers
WHERE  country = 'USA'
       OR score > 500;

SELECT *
FROM   customers
WHERE  NOT score < 500;

SELECT *
FROM   customers
WHERE  score BETWEEN 100 AND 500;

-- ALTERNATIVE method 
SELECT *
FROM   customers
WHERE  score >= 100
       AND score <= 500;

/*       */
SELECT *
FROM   customers
WHERE  country IN ('GERMANY', 'USA');

SELECT *
FROM   customers
WHERE  country NOT IN ('GERMANY', 'USA');

SELECT *
FROM   customers
WHERE  first_name LIKE 'M%';

SELECT *
FROM   customers
WHERE  first_name LIKE '%n';

SELECT *
FROM   customers
WHERE  first_name LIKE '%r%';

SELECT *
FROM   customers
WHERE  first_name LIKE '__r%';