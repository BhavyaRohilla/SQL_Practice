SELECT SUM(Sales) AS Total_Sales
FROM   Sales.Orders;

SELECT   ProductID,
         SUM(Sales) AS Total_Sales
FROM     Sales.Orders
GROUP BY ProductID;

SELECT OrderID,
       OrderDate,
       ProductID,
       Sales,
       SUM(Sales) OVER () AS Total_Sales
FROM   Sales.Orders;

/* TASK 4:
   Find the total sales across all orders and for each product,
   additionally providing details such as OrderID and OrderDate
*/
SELECT OrderID,
       OrderDate,
       ProductID,
       Sales,
       SUM(Sales) OVER () AS Total_Sales,
       SUM(Sales) OVER (PARTITION BY ProductID) AS Sales_By_Product
FROM   Sales.orders;

SELECT OrderID,
       o.OrderDate,
       o.ProductID,
       o.Sales,
       T.Total_Sales,
       P.Sales_By_Product
FROM   Sales.Orders AS o
       CROSS JOIN (SELECT SUM(Sales) AS Total_Sales
                   FROM   Sales.Orders) AS T
       INNER JOIN
       (SELECT   ProductID,
                 SUM(Sales) AS Sales_By_Product
        FROM     Sales.Orders
        GROUP BY ProductID) AS P
       ON o.ProductID = p.ProductID;

/* TASK 5:
   Find the total sales across all orders, for each product,
   and for each combination of product and order status,
   additionally providing details such as OrderID and OrderDate
*/
SELECT OrderID,
       OrderDate,
       ProductID,
       OrderStatus,
       Sales,
       SUM(Sales) OVER () AS Total_Sales,
       SUM(Sales) OVER (PARTITION BY ProductID) AS Sales_By_Product,
       SUM(Sales) OVER (PARTITION BY ProductID, OrderStatus) AS Sales_By_Product_Status
FROM   Sales.orders;

SELECT OrderID,
       OrderDate,
       Sales,
       RANK() OVER (ORDER BY Sales DESC) AS Rank_Sales
FROM   Sales.Orders;