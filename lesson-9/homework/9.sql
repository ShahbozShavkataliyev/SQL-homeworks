-- 1-task
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 2-task
SELECT o.OrderID, c.CustomerName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 3-task
SELECT s.SaleID, p.ProductName, s.SaleAmount
FROM Sales s
INNER JOIN Products p ON s.ProductID = p.ProductID;

-- 4-task
SELECT o.OrderID, c.CustomerName, e.EmployeeName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID;

-- 5-task
SELECT p.ProductName, s.SaleAmount, s.SaleDate
FROM Products p
INNER JOIN Sales s ON p.ProductID = s.ProductID;

-- 6-task
SELECT c.CustomerName, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 7-task
SELECT e.EmployeeName, d.DepartmentName, e.Salary
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 8-task
SELECT s.SaleID, c.CustomerName, s.SaleAmount
FROM Sales s
INNER JOIN Customers c ON s.CustomerID = c.CustomerID;

-- 9-task
SELECT e.EmployeeName, p.ProjectName
FROM Employees e
INNER JOIN Projects p ON e.ProjectID = p.ProjectID;

-- 10-task
SELECT c.CustomerName, p.ProductName, s.SaleAmount
FROM Sales s
INNER JOIN Customers c ON s.CustomerID = c.CustomerID
INNER JOIN Products p ON s.ProductID = p.ProductID;

-- 11-task
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 12-task
SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 13-task
SELECT e.EmployeeName, p.ProjectName
FROM Employees e
RIGHT JOIN Projects p ON e.ProjectID = p.ProjectID;

-- 14-task
SELECT o.OrderID, c.CustomerName
FROM Orders o
RIGHT JOIN Customers c ON o.CustomerID = c.CustomerID;

-- 15-task
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
FULL JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 16-task
SELECT c.CustomerName, o.OrderID
FROM Customers c
FULL JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 17-task
SELECT c.CustomerName, s.SaleID, s.SaleAmount
FROM Customers c
INNER JOIN Sales s ON c.CustomerID = s.CustomerID
WHERE s.SaleAmount > 1000;

-- 18-task
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE d.DepartmentName IS NULL;

-- 19-task
SELECT c.CustomerName, o.OrderID
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- 20-task
SELECT e.EmployeeName, d.DepartmentName, p.ProjectName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
INNER JOIN Projects p ON e.ProjectID = p.ProjectID;

-- 21-task
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
UNION
SELECT e.EmployeeName, d.DepartmentName
FROM Employees e
RIGHT JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 22-task
SELECT c.CustomerName, o.OrderID, s.SaleAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN Sales s ON o.OrderID = s.OrderID;

-- 23-task
SELECT e.EmployeeName, COUNT(p.ProjectID) AS ProjectCount
FROM Employees e
LEFT JOIN Projects p ON e.ProjectID = p.ProjectID
GROUP BY e.EmployeeName;

-- 24-task
SELECT c.CustomerName, SUM(s.SaleAmount) AS TotalSales
FROM Customers c
LEFT JOIN Sales s ON c.CustomerID = s.CustomerID
GROUP BY c.CustomerName;

-- 25-task
SELECT e.EmployeeName, d.DepartmentName, p.ProjectName, s.SaleAmount
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
INNER JOIN Projects p ON e.ProjectID = p.ProjectID
INNER JOIN Sales s ON e.EmployeeID = s.EmployeeID;
