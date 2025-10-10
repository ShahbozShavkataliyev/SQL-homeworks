
-- 1. 
SELECT SaleID, ProductName, SaleDate, SaleAmount,
       ROW_NUMBER() OVER (ORDER BY SaleDate) AS RowNum
FROM ProductSales;

-- 2. 
SELECT ProductName,
       SUM(Quantity) AS TotalQty,
       DENSE_RANK() OVER (ORDER BY SUM(Quantity) DESC) AS RankNo
FROM ProductSales
GROUP BY ProductName;

-- 3. 

SELECT *
FROM (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY CustomerID ORDER BY SaleAmount DESC) AS rn
    FROM ProductSales
) t
WHERE rn = 1;

-- 4. 

SELECT SaleID, ProductName, SaleAmount,
       LEAD(SaleAmount) OVER (ORDER BY SaleDate) AS NextSaleAmount
FROM ProductSales;

-- 5.

SELECT SaleID, ProductName, SaleAmount,
       LAG(SaleAmount) OVER (ORDER BY SaleDate) AS PrevSaleAmount
FROM ProductSales;

-- 6. Sales amounts greater than previous sale’s amount

SELECT SaleID, ProductName, SaleAmount
FROM (
    SELECT *, LAG(SaleAmount) OVER (ORDER BY SaleDate) AS PrevSaleAmount
    FROM ProductSales
) t
WHERE SaleAmount > PrevSaleAmount;

-- 7. Difference in sale amount from previous sale (per product)

SELECT ProductName, SaleDate, SaleAmount,
       SaleAmount - LAG(SaleAmount) OVER (PARTITION BY ProductName ORDER BY SaleDate) AS DiffPrevSale
FROM ProductSales;

-- 8.

SELECT ProductName, SaleDate, SaleAmount,
       ROUND(((LEAD(SaleAmount) OVER (ORDER BY SaleDate) - SaleAmount) / SaleAmount) * 100, 2) AS PercentChange
FROM ProductSales;

-- 9. 
SELECT ProductName, SaleDate, SaleAmount,
       ROUND(SaleAmount / LAG(SaleAmount) OVER (PARTITION BY ProductName ORDER BY SaleDate), 2) AS SaleRatio
FROM ProductSales;

-- 10.
SELECT ProductName, SaleDate, SaleAmount,
       SaleAmount - FIRST_VALUE(SaleAmount) OVER (PARTITION BY ProductName ORDER BY SaleDate) AS DiffFromFirst
FROM ProductSales;

-- 11. 
SELECT ProductName, SaleDate, SaleAmount
FROM (
    SELECT *, LAG(SaleAmount) OVER (PARTITION BY ProductName ORDER BY SaleDate) AS PrevSale
    FROM ProductSales
) t
WHERE SaleAmount > PrevSale;

-- 12. 
SELECT SaleID, ProductName, SaleDate, SaleAmount,
       SUM(SaleAmount) OVER (ORDER BY SaleDate ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningTotal
FROM ProductSales;

-- 13. 
SELECT SaleID, ProductName, SaleAmount,
       AVG(SaleAmount) OVER (ORDER BY SaleDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS MovingAvg3
FROM ProductSales;

-- 14.

SELECT SaleID, ProductName, SaleAmount,
       SaleAmount - AVG(SaleAmount) OVER () AS DiffFromAvg
FROM ProductSales;

-- 15. 

SELECT Name, Department, Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees1;

-- 16. 

SELECT *
FROM (
    SELECT *, DENSE_RANK() OVER (PARTITION BY Department ORDER BY Salary DESC) AS RankInDept
    FROM Employees1
) t
WHERE RankInDept <= 2;

-- 17.

SELECT *
FROM (
    SELECT *, RANK() OVER (PARTITION BY Department ORDER BY Salary ASC) AS rnk
    FROM Employees1
) t
WHERE rnk = 1;

-- 18. 

SELECT Department, Name, Salary,
       SUM(Salary) OVER (PARTITION BY Department ORDER BY Salary ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS RunningSalaryTotal
FROM Employees1;

-- 19. 

SELECT Department, Name, Salary,
       SUM(Salary) OVER (PARTITION BY Department) AS TotalDeptSalary
FROM Employees1;

-- 20. 

SELECT Department, Name, Salary,
       AVG(Salary) OVER (PARTITION BY Department) AS AvgDeptSalary
FROM Employees1;

-- 21. 
SELECT Name, Department, Salary,
       Salary - AVG(Salary) OVER (PARTITION BY Department) AS DiffFromDeptAvg
FROM Employees1;

-- 22. 

SELECT Name, Department, Salary,
       AVG(Salary) OVER (ORDER BY HireDate ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) AS MovingAvg3
FROM Employees1;

-- 23. 

SELECT Name, Department, Salary,
       SUM(Salary) OVER (ORDER BY HireDate ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS Last3HireSum
FROM Employees1;
