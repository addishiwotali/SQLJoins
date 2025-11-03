/* joins: select all the computers from the products table:
using the products table and the categories table, return the product name and the category name */
 SELECT Products.Name , Categories.Name
 From Products
 INNER JOIN Categories
 ON Categories.CategoryID = Products.CategoryID
 WHERE Categories.Name = 'Computers';
 
/* joins: find all product names, product prices, and products ratings that have a rating of 5 */
SELECT Products.Name , Products.Price, Reviews.Rating
FROM Products
INNER JOIN Reviews
ON Products.ProductID = Reviews.ProductID
WHERE Reviews.Rating = 5;
 
/* joins: find the employee with the most total quantity sold.  use the sum() function and group by */
SELECT employees.FirstName , employees.LastName , SUM(Sales.Quantity) AS Total
FROM Sales
INNER JOIN employees
ON employees.employeeID = Sales.employeeID
GROUP BY employees.employeeID
ORDER BY Total DESC 
LIMIT 1;


/* joins: find the name of the department, and the name of the category for Appliances and Games */
SELECT Departments.Name, Categories.Name
FROM Departments
INNER JOIN Categories
ON Departments.DepartmentID = Categories.DepartmentID
WHERE Categories.Name = 'Appliances' or  Categories.Name = 'Games';

/* joins: find the product name, total # sold, and total price sold,
 for Eagles: Hotel California --You may need to use SUM() */
 
SELECT Products.Name , SUM(Sales.Quantity)As 'Total Sold' , SUM(Sales.Quantity + Sales.PricePerUnit)As 'Total Price Sold'
FROM Sales 
INNER JOIN Products
On Products.ProductID = Sales.ProductID
WHERE Products.Name = 'Eagles: Hotel California';


/* joins: find Product name, reviewer name, rating, and comment on the Visio TV. (only return for the lowest rating!) */
SELECT Products.Name, Reviews.Reviewer,Reviews.Rating,Reviews.Comment 
FROM Reviews
INNER JOIN Products
ON Products.ProductID = Reviews.ProductID 
WHERE Products.Name = 'Visio TV' 
ORDER BY Reviews.Rating Asc 
LIMIT 1;

-- ------------------------------------------ Extra - May be difficult
/* Your goal is to write a query that serves as an employee sales report.
This query should return:
-  the employeeID
-  the employee's first and last name
-  the name of each product
-  and how many of that product they sold */

SELECT employees.employeeID , employees.FirstName , employees.LastName , Products.Name As 'Product Name' , Sales.Quantity
FROM Sales
INNER JOIN employees
ON employees.employeeID = Sales.employeeID
INNER JOIN Products
ON Products.ProductID = Sales.ProductID;

