SELECT FirstName,
       LastName
FROM   Sales.Customers
UNION ALL
SELECT FirstName,
       LastName
FROM   Sales.Employees;

SELECT CustomerID,
       LastName
FROM   Sales.Customers
UNION
SELECT FirstName,
       LastName
FROM   Sales.Employees;

SELECT LastName,
       CustomerID
FROM   Sales.Customers
UNION
SELECT EmployeeID,
       LastName
FROM   Sales.Employees;

SELECT CustomerID AS ID,
       LastName AS Last_Name
FROM   Sales.Customers
UNION
SELECT EmployeeID,
       LastName
FROM   Sales.Employees;

SELECT FirstName,
       LastName
FROM   Sales.Employees
INTERSECT
SELECT FirstName,
       LastName
FROM   Sales.Customers;

SELECT 'orders' AS SourceTable,
       OrderID,
       ProductID,
       CustomerID,
       SalesPersonID,
       OrderDate,
       ShipDate,
       Orderstatus,
       ShipAddress,
       BillAddress,
       Quantity,
       Sales,
       CreationTime
FROM   Sales.Orders
UNION
SELECT 'ordersArchive' AS SourceTable,
       OrderID,
       ProductID,
       CustomerID,
       SalesPersonID,
       OrderDate,
       ShipDate,
       Orderstatus,
       ShipAddress,
       BillAddress,
       Quantity,
       Sales,
       CreationTime
FROM   Sales.OrdersArchive;