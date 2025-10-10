-- 1. Combine Two Tables
SELECT p.firstName, p.lastName, a.city, a.state
FROM Person p
LEFT JOIN Address a ON p.personId = a.personId;


-- 2. Employees Earning More Than Their Managers
SELECT e.name AS Employee
FROM Employee e
JOIN Employee m ON e.managerId = m.id
WHERE e.salary > m.salary;


-- 3. Duplicate Emails
SELECT email
FROM Person
GROUP BY email
HAVING COUNT(email) > 1;


-- 4. Delete Duplicate Emails
DELETE p1
FROM Person p1
JOIN Person p2
ON p1.email = p2.email AND p1.id > p2.id;


-- 5. Find those parents who has only girls
SELECT g.ParentName
FROM girls g
WHERE g.ParentName NOT IN (SELECT ParentName FROM boys)
GROUP BY g.ParentName;


-- 6. Total over 50 and least (TSQL2012 database)
SELECT CustomerID,
       SUM(TotalDue) AS TotalSales,
       MIN(Freight) AS LeastWeight
FROM Sales.Orders
WHERE Freight > 50
GROUP BY CustomerID;


-- 7. Carts
SELECT c1.Item AS [Item Cart 1],
       c2.Item AS [Item Cart 2]
FROM Cart1 c1
FULL OUTER JOIN Cart2 c2
ON c1.Item = c2.Item
ORDER BY [Item Cart 1], [Item Cart 2];


-- 8. Customers Who Never Order
SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customerId
WHERE o.id IS NULL;


-- 9. Students and Examinations
SELECT s.student_id,
       s.student_name,
       sub.subject_name,
       COUNT(e.subject_name) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations e
  ON s.student_id = e.student_id AND sub.subject_name = e.subject_name
GROUP BY s.student_id, s.student_name, sub.subject_name
ORDER BY s.student_id, sub.subject_name;
