--1-task
SELECT MIN(Price) AS MinPrice
FROM Products;

--2-task
SELECT MAX(Salary) AS MaxSalary
FROM Employees;

--3-task
SELECT COUNT(*) AS TotalCustomers
FROM Customers;

--4-task
SELECT COUNT(DISTINCT Category) AS UniqueCategories
FROM Products;

--5-task
SELECT SUM(SaleAmount) AS TotalSales
FROM Sales
WHERE ProductID = 7;

--6-task
SELECT AVG(Age) AS AverageAge
FROM Employees;

--7-task
SELECT DepartmentName, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentName;

--8-task
SELECT Category,
       MIN(Price) AS MinPrice,
       MAX(Price) AS MaxPrice
FROM Products
GROUP BY Category;

--9-task
SELECT CustomerID, SUM(SaleAmount) AS TotalSales
FROM Sales
GROUP BY CustomerID;

--10-task
SELECT DepartmentName, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentName
HAVING COUNT(*) > 5;

--11-task
SELECT p.Category,
       SUM(s.SaleAmount) AS TotalSales,
       AVG(s.SaleAmount) AS AvgSales
FROM Sales s
JOIN Products p ON s.ProductID = p.ProductID
GROUP BY p.Category;

--12-task
SELECT COUNT(*) AS HREmployees
FROM Employees
WHERE DepartmentName = 'HR';

--13-task
SELECT DepartmentName,
       MAX(Salary) AS MaxSalary,
       MIN(Salary) AS MinSalary
FROM Employees
GROUP BY DepartmentName;

--14-task
SELECT DepartmentName,
       AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentName;

--15-task
SELECT DepartmentName,
       AVG(Salary) AS AvgSalary,
       COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentName;

--16-task
SELECT Category,
       AVG(Price) AS AvgPrice
FROM Products
GROUP BY Category
HAVING AVG(Price) > 400;

--17-task
SELECT YEAR(SaleDate) AS SalesYear,
       SUM(SaleAmount) AS TotalSales
FROM Sales
GROUP BY YEAR(SaleDate)
ORDER BY SalesYear;

--18-task
SELECT CustomerID, COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) >= 3;

--19-task
SELECT DepartmentName,
       AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentName
HAVING AVG(Salary) > 60000;

--20-task
SELECT Category,
       AVG(Price) AS AvgPrice
FROM Products
GROUP BY Category
HAVING AVG(Price) > 150;

--21-task
SELECT CustomerID,
       SUM(SaleAmount) AS TotalSales
FROM Sales
GROUP BY CustomerID
HAVING SUM(SaleAmount) > 1500;

--22-task
SELECT DepartmentName,
       SUM(Salary) AS TotalSalary,
       AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentName
HAVING AVG(Salary) > 65000;

--23-task
-- (TSQL2012 database reference)
SELECT c.CustomerID,
       SUM(o.TotalAmount) AS TotalAmount,
       MIN(o.TotalAmount) AS LeastPurchase
FROM TSQL2012.Sales.Orders AS o
JOIN TSQL2012.Sales.Customers AS c
  ON o.CustomerID = c.CustomerID
WHERE o.Freight > 50
GROUP BY c.CustomerID;

--24-task
SELECT YEAR(OrderDate) AS SalesYear,
       MONTH(OrderDate) AS SalesMonth,
       SUM(TotalAmount) AS TotalSales,
       COUNT(DISTINCT ProductID) AS UniqueProducts
FROM Orders
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
HAVING COUNT(DISTINCT ProductID) >= 2
ORDER BY SalesYear, SalesMonth;

--25-task
SELECT YEAR(OrderDate) AS OrderYear,
       MIN(Quantity) AS MinQuantity,
       MAX(Quantity) AS MaxQuantity
FROM Orders
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear;

