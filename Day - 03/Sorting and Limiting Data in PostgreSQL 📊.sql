-- Sorting and Limiting Data in PostgreSQL 📊

-- No.	Topic	-------------------->What you'll learn

-- 1	ORDER BY	---------->Sort records in ascending or descending order
-- 2	DISTINCT	---------->Display unique values without duplicates
-- 3	LIMIT		---------->Display only a specific number of records
-- 4	OFFSET		---------->Skip a specific number of records


-- 1: ORDER BY
-- 2. What is ORDER BY?
-- ORDER BY is used to sort records in a table based on one or more columns.
-- You can sort data in two ways:
-- 1. ASC – Ascending order (smallest to largest).
-- 2. DESC – Descending order (largest to smallest).

-- ORDER BY syntax:-
-- For	Accending order:				For descending order:
									
-- SELECT column_name					SELECT column_name
-- FROM table_name						FROM table_name
-- ORDER BY column_name ASC;			ORDER BY column_name DESC;

-- Important: ASC is the default sorting order. So these two queries produce the same ordering:
SELECT * FROM zomato_customers
ORDER BY age;
-- A. ASC – Ascending order
-- Example: Display customers according to their age, from youngest to oldest.

SELECT * FROM zomato_customers
ORDER BY age ASC;

-- B. DESC – Descending order
-- Example: Display customers according to their age, from oldest to youngest.
SELECT * FROM zomato_customers
ORDER BY age DESC;

-- Example 1: Sort customers by total spending, highest first.
SELECT * FROM zomato_customers
ORDER BY total_spent DESC;

-- Example 2: Sort customers by total orders, lowest first.
SELECT * FROM zomato_customers
ORDER BY total_orders ASC;

-- Example 3: Display customers alphabetically by name.
SELECT * FROM zomato_customers
ORDER BY customer_name ASC;

-- Example 4: Display customers from newest signup date to oldest.
SELECT * FROM zomato_customers
ORDER BY signup_date DESC;

-- Sorting using multiple columns

-- Example: Sort customers by city alphabetically,
-- and within each city sort by spending from highest to lowest.
 SELECT * FROM zomato_customers
 ORDER BY city ASC, total_spent DESC;

-- How does it work?
-- 1. First, PostgreSQL sorts customers by city.
-- 2. When multiple customers have the same city, it sorts those customers by spending in descending order.

-- Level 1 – Basic
-- 1. Display all customers sorted by age from youngest to oldest.
SELECT * FROM zomato_customers
ORDER BY age ASC;
-- 2. Display all customers sorted by age from oldest to youngest.
SELECT * FROM zomato_customers
ORDER BY age DESC;
-- 3. Display customers alphabetically by their names.
SELECT * FROM zomato_customers
ORDER BY customer_name ASC;
-- 4. Display customers according to total spending, highest first.
SELECT * FROM zomato_customers
ORDER BY total_spent DESC;
-- Level 2 – Intermediate
-- 5. Display customers according to signup date, oldest signup first.
SELECT * FROM zomato_customers
ORDER BY signup_date ASC;
-- 6. Display customers according to total orders, highest first.
SELECT * FROM zomato_customers
ORDER BY total_orders DESC;
-- 7. Display customers from Pune, sorted by spending from highest to lowest.
SELECT * FROM zomato_customers
WHERE city = 'Pune' ORDER BY total_spent DESC;
-- Level 3 – Data Analyst thinking
-- 8. Display customers sorted by city alphabetically and then by age from highest to lowest.
SELECT * FROM zomato_customers
ORDER BY city ASC, age DESC;
-- 9. Display Gold members sorted by total spending from highest to lowest.
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold'
ORDER BY total_spent DESC;
-- 10. Display Active customers sorted by signup date from newest to
--     oldest and then by total spending from highest to lowest.
SELECT * FROM zomato_customers
WHERE account_status = 'Active'
ORDER BY signup_date DESC,total_spent DESC;




-- DISTINCT Operator:-

-- 1. What is DISTINCT?
-- DISTINCT is used to retrieve unique values from a table by 
-- removing duplicate values from the query result.

-- Imagine your Zomato customer table contains these cities:
-- Customer--->City
-- Rahul	--->Pune
-- Amit	    --->Nashik
-- Priya	--->Mumbai
-- Sneha	--->Pune
-- Rohan	--->Nashik
-- Neha		--->Pune

-- DISTINCT syntax:-

-- SELECT DISTINCT column_name
-- FROM table_name;

SELECT city FROM zomato_customers;
-- You get repeated city names.

-- But if you execute:
SELECT DISTINCT city FROM zomato_customers;
-- Each city appears only once.

-- Remember: DISTINCT does not delete duplicate records from your actual
--           table. It only removes duplicate values from the query result.

-- Example 1: Find all unique cities.
SELECT DISTINCT city FROM zomato_customers;

-- Example 2: Find all unique membership types.
SELECT DISTINCT membership_type FROM zomato_customers;

-- Example 3: Find all unique account statuses.
SELECT DISTINCT account_status FROM zomato_customers;

-- Example 4: Find all unique ages.
SELECT DISTINCT age FROM zomato_customers
ORDER BY age ASC;

-- DISTINCT with multiple columns
-- You can use DISTINCT with two or more columns.
SELECT DISTINCT city, membership_type
FROM zomato_customers;

-- PostgreSQL returns unique combinations of city and membership type.

-- For example:

-- City		Membership
-- Pune		Gold
-- Pune		Silver
-- Pune		Regular
-- Mumbai	Gold
-- Mumbai	Silver
-- Nashik	Gold

-- Notice:
-- - Pune 	+ 	Gold appears only once.
-- - Pune 	+ 	Silver appears only once.
-- - Mumbai + 	Gold appears only once.

-- If the same city has different membership types, each combination is considered unique.

-- Important: DISTINCT city, membership_type does not mean each column is
--			  independently unique. It makes the combination unique.

-- DISTINCT vs COUNT(DISTINCT)
-- You can also count how many unique values exist.

-- Example: Count the number of unique cities.
SELECT COUNT (DISTINCT(city)) FROM zomato_customers;

-- Level 1 – Basic
-- 1. Display all unique cities.
-- 2. Display all unique membership types.
-- 3. Display all unique account statuses.
-- 4. Display all unique genders.
-- 5. Display all unique ages in ascending order.
-- Level 2 – Intermediate
-- 6. Display unique combinations of city and membership type.
-- 7. Display unique combinations of gender and account status.
-- 8. Display unique combinations of city and gender.
-- Level 3 – Data Analyst thinking
-- 9. Count how many unique cities are present in the customer table.
-- 10. Display unique combinations of membership type and account status, sorted alphabetically by membership type.



















































































































