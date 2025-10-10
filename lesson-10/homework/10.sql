-- EASY LEVEL
SELECT c.CustomerName, o.OrderID, o.OrderDate
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT o.OrderID, c.CustomerName, e.EmployeeName, o.OrderDate
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID;

SELECT p.ProductName, c.CategoryName
FROM Products p
INNER JOIN Categories c ON p.Category = c.CategoryID;

SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

SELECT od.OrderID, p.ProductName, od.Quantity
FROM OrderDetails od
INNER JOIN Products p ON od.ProductID = p.ProductID;

SELECT od.OrderID, p.ProductName, od.Quantity, (od.Quantity * p.Price) AS TotalPrice
FROM OrderDetails od
INNER JOIN Products p ON od.ProductID = p.ProductID;

SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

SELECT o.OrderID, c.CustomerName
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID;

SELECT p.ProductName
FROM Products p
LEFT JOIN OrderDetails od ON p.ProductID = od.ProductID
WHERE od.OrderID IS NULL;

SELECT e.EmployeeName, o.OrderID
FROM Employees e
LEFT JOIN Orders o ON e.EmployeeID = o.EmployeeID;


-- MEDIUM LEVEL
SELECT c.CustomerName, COUNT(o.OrderID) AS TotalOrders
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName;

SELECT e.EmployeeName, COUNT(o.OrderID) AS OrdersHandled
FROM Employees e
LEFT JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeName;

SELECT p.ProductName, SUM(od.Quantity) AS TotalSold
FROM Products p
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName;

SELECT c.CategoryName, COUNT(p.ProductID) AS TotalProducts
FROM Categories c
LEFT JOIN Products p ON c.CategoryID = p.Category
GROUP BY c.CategoryName;

SELECT c.CustomerName, SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName;

SELECT e.EmployeeName, SUM(od.Quantity * p.Price) AS TotalSales
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY e.EmployeeName;

SELECT c.CustomerName, COUNT(DISTINCT p.Category) AS CategoriesOrdered
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName;

SELECT d.DepartmentName, COUNT(e.EmployeeID) AS TotalEmployees
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentName;

SELECT c.CustomerName, MAX(o.OrderDate) AS LastOrder
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName;


-- HARD LEVEL
SELECT c.CustomerName, SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName
HAVING SUM(od.Quantity * p.Price) > 1000;

SELECT e.EmployeeName, COUNT(DISTINCT o.OrderID) AS OrdersHandled
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeName
HAVING COUNT(o.OrderID) > 2;

SELECT c.CustomerName, p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName, p.ProductName
HAVING SUM(od.Quantity) > 3;

SELECT e.EmployeeName, c.CustomerName, COUNT(o.OrderID) AS OrdersHandled
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY e.EmployeeName, c.CustomerName;

SELECT c.CustomerName, SUM(od.Quantity * p.Price) AS TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerName
ORDER BY TotalAmount DESC;

SELECT e.EmployeeName, d.DepartmentName, COUNT(o.OrderID) AS OrdersProcessed
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeName, d.DepartmentName;

SELECT p.ProductName, c.CategoryName, SUM(od.Quantity) AS TotalSold
FROM Products p
INNER JOIN Categories c ON p.Category = c.CategoryID
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName, c.CategoryName
HAVING SUM(od.Quantity) > 2;

SELECT c.CustomerName, e.EmployeeName, COUNT(o.OrderID) AS OrdersCount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID
GROUP BY c.CustomerName, e.EmployeeName;

SELECT p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM Products p
INNER JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
HAVING SUM(od.Quantity) = (
    SELECT MAX(SUM(od2.Quantity))
    FROM OrderDetails od2
    INNER JOIN Products p2 ON od2.ProductID = p2.ProductID
    GROUP BY p2.ProductName
);
