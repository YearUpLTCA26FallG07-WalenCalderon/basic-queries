
USE northwind;

-- (Template made By AI)
-- ==========================================
-- WORKBOOK 7 - BASIC QUERIES
-- Author: Walen Calderon
-- ==========================================


-- 01. What is the name of the table that holds
-- the items Northwind sells?

-- Answer: Products


-- 02. List the product ID, product name,
-- and unit price of every product.
SELECT ProductID, ProductName, UnitPrice FROM products;



-- 03. List the product ID, product name, and unit price
-- of every product in ascending order by price.
SELECT ProductID, ProductName, UnitPrice FROM products ORDER BY UnitPrice;



-- 04. What products have a unit price of $7.50 or less?
SELECT ProductID, ProductName, UnitPrice FROM products WHERE UnitPrice <= 7.50 ;


-- 05. What products have at least 100 units on hand?
-- Order them in descending order by price.
SELECT ProductID, ProductName, UnitPrice, UnitsInStock FROM products WHERE UnitsInStock >= 100 ORDER BY UnitPrice DESC;


-- 06. What products have at least 100 units on hand?
-- Order by price descending.
-- If prices are equal, order by product name ascending.
SELECT ProductID, ProductName, UnitPrice, UnitsInStock FROM products WHERE UnitsInStock >= 100 ORDER BY UnitPrice DESC, ProductName ASC;



-- 07. What products have no units on hand,
-- but one or more units on backorder?
-- Order them by product name.
SELECT ProductID, ProductName, UnitPrice, UnitsInStock 
FROM products 
WHERE UnitsInStock = 0 AND UnitsOnOrder >= 1 
ORDER BY ProductName ASC;



-- 08. What is the name of the table that holds
-- the categories of the items Northwind sells?

-- Answer: categories


-- 09. List all columns and rows of the categories table.
-- What is the category ID of seafood?
SELECT * FROM categories;



-- Seafood Category ID: 8


-- 10. How does the products table identify
-- the category of each item?
-- Write a query to list all seafood products.
SELECT ProductID, ProductName ,CategoryID, UnitPrice FROM products WHERE CategoryID = 8;

-- Answer: The products table uses a foreign key called CategoryID, which references the primary key of the categories table.



-- 11. What are the first and last names
-- of all Northwind employees?
SELECT EmployeeID, FirstName, LastName From employees;


-- 12. What employees have "manager" in their titles?
SELECT EmployeeID, FirstName, LastName, Title  From employees WHERE Title LIKE '%manager%' ;


-- 13. List the distinct job titles in employees.
SELECT DISTINCT Title From employees;


-- 14. What employees have a salary
-- between $2000 and $2500?
SELECT EmployeeID, FirstName, LastName, Salary FROM employees WHERE Salary BETWEEN 2000 AND 2500;



-- 15. List all information about Northwind's suppliers.
SELECT *  FROM suppliers;



-- 16. How does the products table identify its suppliers?
-- Write a query to list all products
-- supplied by "Tokyo Traders".

SELECT * FROM products;



-- Answer: Using the FK of the SuplierID as a reference for the unique key inside the suppliers


