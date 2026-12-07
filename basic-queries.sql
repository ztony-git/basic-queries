-- Basic Queries
USE northwind;

-- Q1: What is the name of the table that holds the items Northwind sells?
-- products

-- Q2: Write a query to list the product id, product name, and unit price of every product.
SELECT ProductID, ProductName, UnitPrice
FROM products;

-- Q3: Write a query to list the product id, product name, and unit price of every product. Except this time, sort them in ascending order by price.
SELECT ProductID, ProductName, UnitPrice
FROM products
ORDER BY UnitPrice;

-- Q4: What are the products that we carry where the unit price is $7.50 or less?
SELECT *
FROM products
WHERE UnitPrice <= 7.5;

-- Q5: What are the products that we carry where we have at least 100 units on hand? Order them in descending order by price.
SELECT *
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC;

/* 
-- Q6: What are the products that we carry where we have at least 100 units on hand?
Order them in descending order by price. If two or more have the same price, list
those in ascending order by product name. */
SELECT *
FROM products
WHERE UnitsInStock >= 100
ORDER BY UnitPrice DESC, ProductName;

-- Q7: What are the products that we carry where we have no units on hand, but 1 or more units of them on backorder? Order them by product name.
SELECT *
FROM products
WHERE UnitsInStock < 1 AND UnitsOnOrder > 0
ORDER BY ProductName;

-- Q8: What is the name of the table that holds the types (categories) of the items Northwind sells?
-- categories

-- Q9: Write a query that lists all of the columns and all the rows of the categories table. What is the category id of seafood?
SELECT *
FROM categories;
-- category id of seafood = 8

-- Q10: Examine the Products table. How does it identify the type (category) of each item sold? Write a query to list all of the seafood items we carry.
SELECT *
FROM products
WHERE CategoryID = 8;

-- Q11: What are the first and last names of all of the Northwind employees?
SELECT FirstName, LastName
FROM employees;

-- Q12: What employees have "manager" in their titles?
SELECT * 
FROM employees
WHERE Title LIKE "%Manager%";

-- Q13: List the distinct job titles in employees.
SELECT DISTINCT Title
FROM employees;

-- Q14: What employees have a salary that is between $2000 and $2500?
SELECT *
FROM employees
WHERE SALARY BETWEEN 2000 AND 2500;

-- Q15: List all the information about all of Northwind's suppliers.
SELECT *
FROM suppliers;

/*
-- Q16: Examine the Products table. How do you know what supplier supplies each
product? Write a query to list all the items that "Tokyo Traders" supplies to
Northwind */
/*
I'm able to tell what supplier supplies each product by looking at SupplierID in products.
*/
SELECT *
FROM products
WHERE SupplierID = 4;
