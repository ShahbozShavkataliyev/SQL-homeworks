--1-task
exec sp_rename 'Products.ProductName','Name','column'
--2-task
select * from Customers as Client;
--3-task
select ProductName
from Products_Discounted
UNION
select ProductName 
from Products
--4-task
SELECT ProductName 
FROM Products
INTERSECT
SELECT ProductName 
FROM Products_Discounted;
--5-task
SELECT DISTINCT CustomerName, Country
FROM Customers;
--6-task
select *,
case when Price > 1000 then 'High'
	 when Price <= 1000 then 'Low'	
	 end
	 from Products 
--7-task
select *,
IIF(Stock > 100, 'Yes', 'No') as StockQuantity 
from Products_Discounted 
--8-task
select ProductName
from Products
UNION
select ProductName 
from Products_Discounted
--9-task
SELECT ProductName 
FROM Products
EXCEPT
SELECT ProductName 
FROM Products_Discounted;
--10-task
select *,
IIF(Price > 1000, 'Expensive', 'Affordable') as conditional 
from Products 
--11-task
SELECT *
FROM Employees
WHERE Age < 25 OR Salary > 60000;
--12-task
update employees
set salary = Salary*1.10
where EmployeeID = 5 or Department = 'HR'
--13-task
select *,
case when SaleAmount > 500 then 'Top Tier'
  	 when SaleAmount between 200 and 500 then 'Mid Tier'
	 else 'Low Tier' end 
	 From Sales
--14-task
SELECT CustomerID 
FROM Orders
EXCEPT
SELECT CustomerID 
FROM Sales;
--15-task
select CustomerID, Quantity,
case 
	 when Quantity = 1 THEN '3%'
     when Quantity BETWEEN 2 AND 3 THEN '5%'
     else '7%'
	 end as DiscountPercentage
	 from orders
