-- Filtering data using SQL operators

-- No.	Topic	 				What you will learn

-- 1	IN	       			    Match multiple values
-- 2	NOT IN	  			    Exclude multiple values
-- 3	BETWEEN	    			Filter within a range
-- 4	NOT BETWEEN   			Exclude a range
-- 5	LIKE	   			    Pattern matching
-- 6	NOT LIKE				Exclude matching patterns
-- 7	ILIKE	                Case-insensitive pattern matching
-- 8	Combined filtering	    Use multiple conditions together

-- 1.IN operator
--   Meaning: The IN operator checks whether a
--   column value matches any value in a specified list.

-- Syntax:-
-- SELECT *
-- FROM table_name
-- WHERE column_name IN (value1, value2, value3);

CREATE TABLE zomato_customers(
	customer_id SERIAL PRIMARY KEY,
	customer_name VARCHAR(50) NOT NULL,
	city VARCHAR(50),
	age INT,
	gender VARCHAR(10),
	membership_type VARCHAR(20),
	total_orders INT DEFAULT 0,
	total_spent NUMERIC(10,2),
	account_status VARCHAR(20),
	signup_date DATE
);

SELECT * FROM zomato_customers;

INSERT INTO zomato_customers
(customer_name, city, age, gender, membership_type,
 total_orders, total_spent, account_status, signup_date)
VALUES
('Rahul Sharma', 'Pune', 22, 'Male', 'Gold', 45, 12500.00, 'Active', '2024-01-15'),
('Amit Patil', 'Nashik', 25, 'Male', 'Silver', 20, 5600.00, 'Active', '2024-02-10'),
('Priya Shah', 'Mumbai', 23, 'Female', 'Gold', 60, 18500.00, 'Active', '2023-11-20'),
('Sneha Jadhav', 'Pune', 21, 'Female', 'Regular', 12, 2400.00, 'Active', '2024-03-05'),
('Rohan More', 'Nashik', 28, 'Male', 'Gold', 75, 22000.00, 'Active', '2023-08-12'),
('Neha Kulkarni', 'Mumbai', 24, 'Female', 'Silver', 30, 7800.00, 'Inactive', '2024-01-22'),
('Akash Deshmukh', 'Nagpur', 26, 'Male', 'Regular', 8, 1800.00, 'Active', '2024-04-18'),
('Pooja Joshi', 'Pune', 27, 'Female', 'Gold', 90, 27500.00, 'Active', '2023-06-14'),
('Vikram Pawar', 'Nashik', 30, 'Male', 'Silver', 35, 9200.00, 'Active', '2023-12-01'),
('Anjali Mehta', 'Mumbai', 22, 'Female', 'Regular', 15, 3200.00, 'Inactive', '2024-05-09'),

('Sanket Shinde', 'Aurangabad', 24, 'Male', 'Gold', 55, 16000.00, 'Active', '2023-09-17'),
('Kavita Rao', 'Pune', 29, 'Female', 'Silver', 28, 6900.00, 'Active', '2024-02-25'),
('Darshan Patil', 'Kolhapur', 23, 'Male', 'Regular', 10, 2100.00, 'Active', '2024-06-11'),
('Aishwarya Nair', 'Mumbai', 26, 'Female', 'Gold', 82, 24900.00, 'Active', '2023-07-19'),
('Harshad Gaikwad', 'Nashik', 31, 'Male', 'Silver', 40, 10500.00, 'Inactive', '2023-10-08'),
('Meera Desai', 'Nagpur', 22, 'Female', 'Regular', 18, 3900.00, 'Active', '2024-03-21'),
('Omkar Joshi', 'Pune', 25, 'Male', 'Gold', 68, 19800.00, 'Active', '2023-05-16'),
('Riya Kapoor', 'Mumbai', 21, 'Female', 'Silver', 22, 5100.00, 'Active', '2024-04-02'),
('Nikhil More', 'Aurangabad', 27, 'Male', 'Regular', 14, 2800.00, 'Inactive', '2024-01-30'),
('Sakshi Kulkarni', 'Nashik', 24, 'Female', 'Gold', 52, 15300.00, 'Active', '2023-09-25'),

('Aditya Shah', 'Pune', 32, 'Male', 'Silver', 38, 9900.00, 'Active', '2023-12-15'),
('Komal Pawar', 'Kolhapur', 23, 'Female', 'Regular', 9, 1700.00, 'Active', '2024-07-01'),
('Karan Malhotra', 'Mumbai', 29, 'Male', 'Gold', 95, 31000.00, 'Active', '2023-04-10'),
('Isha Patil', 'Nagpur', 25, 'Female', 'Silver', 32, 8100.00, 'Active', '2024-02-14'),
('Pranav Shinde', 'Nashik', 22, 'Male', 'Regular', 16, 3500.00, 'Inactive', '2024-05-22'),
('Tanvi Joshi', 'Pune', 28, 'Female', 'Gold', 73, 21500.00, 'Active', '2023-08-30'),
('Sahil Khan', 'Mumbai', 26, 'Male', 'Silver', 42, 11200.00, 'Active', '2023-11-05'),
('Mrunal Deshmukh', 'Aurangabad', 24, 'Female', 'Regular', 11, 2300.00, 'Active', '2024-06-19'),
('Yash Patil', 'Kolhapur', 27, 'Male', 'Gold', 58, 17100.00, 'Active', '2023-10-12'),
('Shreya Shah', 'Nashik', 23, 'Female', 'Silver', 25, 6200.00, 'Inactive', '2024-03-28'),

('Abhishek Rao', 'Pune', 30, 'Male', 'Regular', 19, 4300.00, 'Active', '2024-01-08'),
('Mansi Mehta', 'Mumbai', 22, 'Female', 'Gold', 88, 26800.00, 'Active', '2023-06-23'),
('Tejas More', 'Nagpur', 25, 'Male', 'Silver', 34, 8700.00, 'Active', '2023-12-29'),
('Rutuja Pawar', 'Nashik', 26, 'Female', 'Regular', 13, 2900.00, 'Active', '2024-04-15'),
('Manish Sharma', 'Pune', 33, 'Male', 'Gold', 105, 34500.00, 'Active', '2023-03-11'),
('Aditi Kulkarni', 'Kolhapur', 21, 'Female', 'Silver', 21, 4900.00, 'Inactive', '2024-05-30'),
('Saurabh Jadhav', 'Mumbai', 28, 'Male', 'Regular', 17, 3700.00, 'Active', '2024-02-06'),
('Pallavi Desai', 'Aurangabad', 27, 'Female', 'Gold', 64, 19000.00, 'Active', '2023-07-07'),
('Akshay Gaikwad', 'Nashik', 24, 'Male', 'Silver', 29, 7400.00, 'Active', '2024-01-19'),
('Nikita Nair', 'Pune', 25, 'Female', 'Regular', 7, 1450.00, 'Inactive', '2024-06-25'),

('Chaitanya Patil', 'Nagpur', 29, 'Male', 'Gold', 79, 23500.00, 'Active', '2023-09-03'),
('Swati Shah', 'Mumbai', 31, 'Female', 'Silver', 36, 9400.00, 'Active', '2023-10-20'),
('Gaurav More', 'Pune', 22, 'Male', 'Regular', 14, 3100.00, 'Active', '2024-07-12'),
('Manasi Joshi', 'Nashik', 28, 'Female', 'Gold', 70, 20500.00, 'Active', '2023-05-27'),
('Ritesh Pawar', 'Kolhapur', 26, 'Male', 'Silver', 31, 8200.00, 'Inactive', '2024-03-14'),
('Deepa Rao', 'Mumbai', 24, 'Female', 'Regular', 20, 4500.00, 'Active', '2024-04-27'),
('Varun Deshmukh', 'Aurangabad', 32, 'Male', 'Gold', 91, 28900.00, 'Active', '2023-08-05'),
('Priti Shinde', 'Pune', 23, 'Female', 'Silver', 27, 6700.00, 'Active', '2024-02-18'),
('Nitin Kulkarni', 'Nashik', 35, 'Male', 'Regular', 6, 1200.00, 'Inactive', '2024-06-08'),
('Sonal Mehta', 'Nagpur', 27, 'Female', 'Gold', 66, 19400.00, 'Active', '2023-11-13');

SELECT COUNT(*) FROM zomato_customers;
SELECT * FROM zomato_customers;

-- Level 1 – Basic
-- 1. Find customers from Pune, Mumbai and Nashik.
SELECT * FROM zomato_customers            -- IN operator allow us to find more than 1 item at a time
WHERE city in ('Pune','Mumbai','Nashik'); -- without using AND , OR operators

SELECT COUNT(*) FROM zomato_customers
WHERE city in ('Pune','Mumbai','Nashik');

SELECT * FROM zomato_customers;
-- 2. Find customers with Gold membership.
SELECT * FROM zomato_customers
WHERE membership_type in ('Gold');

SELECT COUNT(*) FROM zomato_customers
WHERE membership_type in ('Gold');
-- 3. Find customers whose account status is Active or Inactive.
SELECT * FROM zomato_customers
WHERE account_status in ('Active','Inactive');

SELECT * FROM zomato_customers
WHERE account_status in ('Active');

SELECT * FROM zomato_customers
WHERE account_status in ('Inactive');
-- 4. Find customers aged 22, 25 or 30.
SELECT * FROM zomato_customers
WHERE age in (22,25,30);
-- Level 2 – Intermediate
SELECT * FROM zomato_customers;
-- 5. Find customers from Pune, Nagpur or Kolhapur who have Gold membership.
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Nagpur','Kolhapur') AND membership_type IN ('Gold');
-- 6. Find customers with total orders of 20, 45, 60 or 90.
SELECT * FROM zomato_customers
WHERE total_orders IN (20, 45, 60,90);
-- 7. Find customers from Mumbai, Pune or Nashik who are female.
SELECT * FROM zomato_customers
WHERE city IN ('Mumbai','Pune','Nashik') AND gender IN ('Female');
-- 8. Find customers whose membership is Silver or Regular and account status is Active.
SELECT * FROM zomato_customers
WHERE membership_type IN ('Silver','Regular') AND account_status IN ('Active');
-- Level 3 – Think like a Data Analyst
-- 9. A marketing team wants to target customers from Pune, Mumbai and Nagpur. Write a query to find them.
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Mumbai','Nagpur');
-- 10. A company wants to identify high-engagement customers with Gold membership and total orders of 50, 60, 70 or 90. Write a query.
SELECT * FROM zomato_customers
WHERE membership_type IN ('Gold') AND total_orders IN (50,60,70,90);
-- Important: Don't use OR for these exercises. Practise using the IN operator.



-- NOT IN Operator:-

-- 1. What is NOT IN?
-- The NOT IN operator is used to exclude multiple values from the results.
-- In simple words:
-- - IN → Show selected values.
-- - NOT IN → Exclude selected values.

-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name NOT IN (value1, value2, value3);

ALTER TABLE zomato_customers 
RENAME TO demodata;

ALTER TABLE demodata 
RENAME TO zomato_customers;
-- Example 1: Find customers who are not from Pune or Mumbai.
SELECT *
FROM zomato_customers
WHERE city NOT IN ('Pune', 'Mumbai');
-- Example 2: Find customers who don't have Gold membership.
SELECT *
FROM zomato_customers
WHERE membership_type NOT IN ('Gold');
-- Example 3: Find customers who are neither from Pune, Nashik nor Nagpur.
SELECT *
FROM zomato_customers
WHERE city NOT IN ('Pune', 'Nashik', 'Nagpur');
-- Example 4: Find customers who are not 22, 25 or 30 years old.
SELECT *
FROM zomato_customers
WHERE age NOT IN (22, 25, 30);

-- NOT IN and NULL 
-- If a NOT IN list contains NULL, the condition may return no rows because comparisons become unknown.
SELECT *
FROM zomato_customers
WHERE city NOT IN ('Pune', NULL);

-- Level 1 – Basic
-- 1. Find customers who are NOT from Pune.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Pune');
-- 2. Find customers who do NOT have Gold membership.
SELECT * FROM zomato_customers
WHERE membership_type NOT IN ('Gold');
-- 3. Find customers whose account status is NOT Inactive.
SELECT * FROM zomato_customers
WHERE account_status NOT IN ('Inactive');
-- 4. Find customers whose age is NOT 22, 25 or 30.
SELECT * FROM zomato_customers
WHERE age NOT IN (22,25,30);
-- Level 2 – Intermediate
-- 5. Find customers who are NOT from Pune, Mumbai or Nashik.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Pune','Mumbai','Nashik');
-- 6. Find customers who do NOT have Silver or Regular membership.
SELECT * FROM zomato_customers
WHERE membership_type NOT IN ('Silver','Regular');
-- 7. Find customers who are NOT from Nagpur or Kolhapur and have Active accounts.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Nagpur','Kolhapur') AND account_status in('Active');
-- 8. Find customers who are NOT aged 21, 22, 23 or 24 and have Gold membership.
SELECT * FROM zomato_customers
WHERE age NOT IN (21,22,23,24) AND membership_type IN ('Gold');
-- Level 3 – Data Analyst thinking
-- 9. A marketing company wants to exclude customers from Pune and Mumbai.
   -- Find the remaining customers who have spent more than ₹10,000.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Pune','Mumbai') AND total_spent>10000;
-- 10. Zomato wants to target customers who are NOT from Nashik or Nagpur, 
    -- have Gold or Silver membership, and have placed more than 30 orders.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Nashik','Nagpur') AND membership_type IN ('Gold','Silver') AND total_orders>30;



-- BETWEEN Operator
--1. What is BETWEEN?
--The BETWEEN operator is used to find values within a specified range.
--Important: BETWEEN includes both the starting and ending values.

-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name BETWEEN start_value AND end_value;

-- 1.Imagine Zomato wants to find customers whose total spending is between ₹5,000 and ₹15,000.
-- instead of this code 
SELECT * FROM zomato_customers
WHERE total_spent >= 5000
AND total_spent <= 15000;

-- we can use between operator to solve this
SELECT * FROM zomato_customers
WHERE total_spent BETWEEN 5000 AND 15000;

-- Example 1: Find customers aged between 22 and 28.
SELECT * FROM zomato_customers
WHERE age BETWEEN 22 AND 28;
-- Example 2: Find customers who have placed between 20 and 50 orders.
SELECT * FROM zomato_customers
WHERE total_orders BETWEEN 20 AND 50;
-- Example 3: Find customers whose spending is between ₹10,000 and ₹25,000.
SELECT * FROM zomato_customers
WHERE total_spent BETWEEN 10000 AND 25000;
-- Example 4: Find customers who signed up during January to March 2024.
SELECT * FROM zomato_customers
WHERE signup_date BETWEEN '2024-01-01' AND '2024-03-31';

-- Level 1 – Basic
-- 1. Find customers aged between 22 and 28.
SELECT * FROM zomato_customers
WHERE age BETWEEN 22 AND 28;
-- 2. Find customers who have placed between 20 and 50 orders.
SELECT * FROM zomato_customers
WHERE total_orders BETWEEN 20 AND 50;
-- 3. Find customers whose total spending is between ₹5,000 and ₹15,000.
SELECT * FROM zomato_customers
WHERE total_spent BETWEEN 5000 AND 15000;
-- 4. Find customers who signed up between January 1 and June 30, 2024.
SELECT * FROM zomato_customers
WHERE signup_date BETWEEN '2024-01-01' AND '2024-01-30';
-- Level 2 – Intermediate
-- 5. Find Gold members aged between 22 and 30.
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold' AND age BETWEEN 22 AND 30;
-- 6. Find Active customers whose total spending is between ₹10,000 and ₹25,000.
SELECT * FROM zomato_customers
WHERE account_status='Active' AND total_spent BETWEEN 10000 AND 25000;
-- 7. Find customers from Pune or Mumbai whose total orders are between 20 and 70.
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Mumbai') AND total_orders BETWEEN 20 AND 70; 
-- Level 3 – Data Analyst thinking
-- 8. Identify customers who have spent between ₹15,000 and ₹30,000 and placed between 50 and 100 orders.
SELECT * FROM zomato_customers
WHERE total_spent BETWEEN 15000 AND 30000 AND total_orders BETWEEN 50 AND 100;
-- 9. Find customers who signed up between July 1 and December 31, 2023, and have Gold membership.
SELECT * FROM zomato_customers
WHERE signup_date BETWEEN '2023-07-01' AND '2023-12-31' AND membership_type = 'Gold';
-- 10. Find customers aged between 22 and 30, excluding those from Nashik.
SELECT * FROM zomato_customers
WHERE age BETWEEN 22 AND 30 AND city <> 'Nashik';


-- NOT BETWEEN Operator
-- 1. What is NOT BETWEEN?
-- NOT BETWEEN is used to find values that are outside a specified range.
-- Remember:
-- - BETWEEN → Values inside the range.
-- - NOT BETWEEN → Values outside the range.
-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name NOT BETWEEN start_value AND end_value;

-- Imagine Zomato wants to find customers who have spent either less than ₹5,000 or more than ₹15,000.
-- Without NOT BETWEEN:
SELECT *
FROM zomato_customers
WHERE total_spent < 5000
OR total_spent > 15000;

-- Using NOT BETWEEN:
SELECT *
FROM zomato_customers
WHERE total_spent NOT BETWEEN 5000 AND 15000;

-- Example 1: Find customers younger than 22 or older than 28.
SELECT * FROM zomato_customers
WHERE age NOT BETWEEN 22 AND 28;
-- This excludes ages 22 through 28, including both endpoints.

-- Example 2: Find customers who have placed fewer than 20 or more than 50 orders.
SELECT * FROM zomato_customers
WHERE total_orders NOT BETWEEN 20 AND 50;

-- Example 3: Find customers whose spending is outside ₹10,000–₹25,000.
SELECT * FROM zomato_customers
WHERE total_spent NOT BETWEEN 10000 AND 25000;

-- Example 4: Find customers who signed up outside January–June 2024.
SELECT * FROM zomato_customers								-- this is DD-MM-YYYY format this not use in SQL
WHERE signup_date NOT BETWEEN '01-01-2024' AND '30-06-2024';-- it give result but it is confusing in DD&MM

SELECT * FROM zomato_customers -- ISO 8601 standard certified this is no longer confution it means alweas YYYY-MM-DD 
WHERE signup_date NOT BETWEEN '2024-01-01' AND '2024-06-30'; -- no longer confution to user and SQL

-- Understand the difference
-- Suppose we have these ages:
-- 18, 20, 22, 25, 28, 30, 35

-- BETWEEN 22 AND 28
-- 18, 20, 22, 25, 28, 30, 35
-- Included: 22, 25, 28

-- NOT BETWEEN 22 AND 28
-- 18, 20, 22, 25, 28, 30, 35
-- Included: 18, 20, 30, 35

-- Level 1 – Basic
-- 1. Find customers whose age is NOT between 22 and 28.
SELECT * FROM zomato_customers
WHERE age NOT BETWEEN 22 AND 28;
SELECT * FROM zomato_customers
WHERE age BETWEEN 22 AND 28;
-- 2. Find customers whose total orders are NOT between 20 and 50.
SELECT * FROM zomato_customers
WHERE total_orders NOT BETWEEN 20 AND 50;
SELECT * FROM zomato_customers
WHERE total_orders BETWEEN 20 AND 50;
-- 3. Find customers whose total spending is NOT between ₹5,000 and ₹15,000.
SELECT * FROM zomato_customers
WHERE total_spent NOT BETWEEN 5000 AND 15000;
SELECT * FROM zomato_customers
WHERE total_spent BETWEEN 5000 AND 15000;
-- 4. Find customers whose signup date is NOT between January 1 and June 30, 2024.
SELECT * FROM zomato_customers
WHERE signup_date NOT BETWEEN '2024-01-01' AND '2024-06-30';
SELECT * FROM zomato_customers
WHERE signup_date BETWEEN '2024-01-01' AND '2024-06-30';
-- Level 2 – Intermediate
-- 5. Find Gold members whose age is NOT between 22 and 30.
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold' AND age NOT BETWEEN 22 AND 30;
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold' AND age BETWEEN 22 AND 30;
-- 6. Find Active customers whose spending is NOT between ₹10,000 and ₹25,000.
SELECT * FROM zomato_customers
WHERE account_status = 'Active' AND total_spent NOT BETWEEN 10000 AND 25000;
SELECT * FROM zomato_customers
WHERE account_status = 'Active' AND total_spent BETWEEN 10000 AND 25000;
-- 7. Find customers from Pune or Mumbai whose total orders are NOT between 20 and 70.
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Mumbai') AND total_orders NOT BETWEEN 20 AND 70;
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Mumbai') AND total_orders BETWEEN 20 AND 70;
-- Level 3 – Data Analyst thinking
-- 8. Find customers whose spending is outside ₹15,000–₹30,000 AND whose orders are outside 20–50.
SELECT * FROM zomato_customers
WHERE (total_spent NOT BETWEEN 15000 AND 30000) AND (total_orders NOT BETWEEN 20 AND 50);
SELECT * FROM zomato_customers
WHERE (total_spent BETWEEN 15000 AND 30000) AND (total_orders BETWEEN 20 AND 50);
-- 9. Find customers who signed up outside July–December 2023 and have Gold membership.
SELECT * FROM zomato_customers
WHERE (signup_date NOT BETWEEN '2023-07-01' AND '2023-12-31') AND (membership_type='Gold');
SELECT * FROM zomato_customers
WHERE (signup_date BETWEEN '2023-07-01' AND '2023-12-31') AND (membership_type='Gold');
-- 10. Find customers whose age is NOT between 22 and 30, excluding customers from Nashik.
SELECT * FROM zomato_customers
WHERE (age NOT BETWEEN 22 AND 30) AND city <> 'Nashik';
SELECT * FROM zomato_customers
WHERE (age BETWEEN 22 AND 30) AND city <> 'Nashik';


-- LIKE Operator 🔎
-- What is LIKE?
-- LIKE is used to search for a particular pattern in text values.
-- For example, suppose Zomato wants to find customers whose names start with the letter R.
-- Instead of checking every customer manually, we can use LIKE.
-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name LIKE 'pattern';

-- Understanding wildcards
-- PostgreSQL provides two important wildcards for LIKE.
-- A. Percentage sign %
-- % means zero or more characters.

-- Examples using customer_name

-- R%
-- Starts with R
-- Rahul, Rohan, Raj

-- %a
-- Ends with a
-- Priya, Sneha, Neha

-- %ah%
-- Contains ah anywhere
-- Rahul, Sahil

-- %ul
-- Ends with ul
-- Rahul

-- B. Underscore _
-- _ means exactly one character.

-- Pattern	---------->Meaning

-- R_hul	----->R, any one character, hul
-- A_it	----->A, any one character, it
-- ____	----->Exactly 4 characters
-- Remember:
-- - % = zero or more characters.
-- - _ = exactly one character.

-- Example 1: Find customers whose names start with R.
SELECT * FROM zomato_customers
WHERE customer_name LIKE 'R%';

-- Example 2: Find customers whose names end with a.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%a';

-- Example 3: Find customers whose names contain ah.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%ah%';

-- Example 4: Find customers whose names have exactly 5 characters.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '_____'; -- need 1 _ for space between name like rahul=5,sharma=6 but_ is 12 
										-- one space also include in this name

SELECT * FROM zomato_customers
WHERE customer_name LIKE 'R_hul_______'; -- for searching name space also inlude 

-- Example 5: Find customers whose names start with A and end with t.
SELECT * FROM zomato_customers
WHERE customer_name LIKE 'A%t';

SELECT * FROM zomato_customers
WHERE customer_name LIKE 'R%a';

-- Important PostgreSQL point 
-- LIKE is case-sensitive.

-- WHERE customer_name LIKE 'r%';
-- This searches for lowercase r, not uppercase R.

-- Level 1 – Basic
-- 1. Find customers whose names start with A.
SELECT * FROM zomato_customers
WHERE customer_name LIKE 'A%';
-- 2. Find customers whose names end with a.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%a';
-- 3. Find customers whose names contain an.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%an%';
-- 4. Find customers whose names start with R and end with l.
SELECT * FROM zomato_customers
WHERE customer_name LIKE 'R%l';
-- Level 2 – Intermediate
-- 5. Find customers whose names have exactly 5 characters.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '_____';

SELECT * FROM zomato_customers
WHERE LENGTH(customer_name) = 5;
-- 6. Find customers whose names have exactly 6 characters.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '______';
-- 7. Find customers whose names contain ha anywhere.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%ha%';
-- 8. Find customers whose names start with P and contain a.
SELECT * FROM zomato_customers
WHERE customer_name LIKE 'P%a%';
-- Level 3 – Data Analyst thinking
-- 9. Find customers whose names start with S or R using pattern matching.
SELECT * FROM zomato_customers
WHERE customer_name LIKE ('S%') OR customer_name LIKE ('R%');
-- 10. Find customers whose names contain a and whose membership type is Gold.
SELECT * FROM zomato_customers
WHERE customer_name LIKE '%a%' AND membership_type='Gold';


-- NOT LIKE Operator 🔎
-- 1. What is NOT LIKE?
-- NOT LIKE is used to exclude text values that match a given pattern.
-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name NOT LIKE 'pattern';

-- NOT LIKE is also case-sensitive.

-- For example:
-- Suppose Zomato wants to find customers whose names do not start with R.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE 'R%';

-- Example 2: Find customers whose names do not end with a.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '%a';

-- Example 3: Find customers whose names do not contain ah.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '%ah%';

-- Example 4: Find customers whose names do not start with A.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE 'A%';

-- Example 5: Find customers whose names do not have exactly 5 characters.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '_____';

SELECT * FROM zomato_customers
WHERE LENGTH(customer_name)=5;

-- Combining NOT LIKE with AND and OR
-- You can combine NOT LIKE with other conditions.

-- Example 6: Find customers whose names do not start with R and whose membership is Gold.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE 'R%' AND membership_type ='Gold';

-- Example 7: Find customers whose names do not start with A or R.
SELECT * FROM zomato_customers
WHERE (customer_name NOT LIKE 'R%') AND (customer_name NOT LIKE 'A%');

-- Level 1 – Basic
-- 1. Find customers whose names do not start with A.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE 'A%';
-- 2. Find customers whose names do not end with a.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '%a';
-- 3. Find customers whose names do not contain an.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '%an%';
-- 4. Find customers whose names do not start with R.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE 'R%';
-- Level 2 – Intermediate
-- 5. Find customers whose names do not contain ha.
SELECT * FROM zomato_customers
WHERE customer_name  NOT LIKE '%ha%';
-- 6. Find customers whose names do not have exactly 5 characters.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '_____';

SELECT * FROM zomato_customers
WHERE LENGTH(customer_name)=5;
-- 7. Find Gold members whose names do not start with P.
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold' AND customer_name NOT LIKE 'P%'; 
-- 8. Find customers whose names neither start with A nor start with R.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE ('A%') AND customer_name NOT LIKE ('R%');
-- Level 3 – Data Analyst thinking
-- 9. Find customers whose names do not contain a and whose membership type is Gold.
SELECT * FROM zomato_customers
WHERE customer_name NOT LIKE '%a%' AND membership_type ='Gold';
-- 10. Find Active customers whose names do not start with S and do not end with a.
SELECT * FROM zomato_customers
WHERE account_status IN ('Active')
AND customer_name NOT LIKE 'S%'
AND customer_name NOT LIKE '%a'; 


-- ILIKE Operator 🔎
-- What is ILIKE?
-- In PostgreSQL, ILIKE is used for case-insensitive pattern matching.
-- It means PostgreSQL ignores the difference between uppercase and lowercase letters while searching.
-- For example, these names begin with different cases:
-- - Rahul
-- - rahul
-- - RAHUL
-- - rAhUl
-- Using ILIKE 'r%', PostgreSQL can match all of them.

-- Syntax:-
-- SELECT * FROM table_name
-- WHERE column_name ILIKE 'pattern';
-- Remember: ILIKE is a PostgreSQL-specific extension; it is not standard SQL.

-- Example 1: Find customers whose names start with R or r.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE 'r%';

SELECT * FROM zomato_customers
WHERE customer_name ILIKE 'R%';

-- Example 2: Find customers whose names end with a or A.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%A';

SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%a';

-- Example 3: Find customers whose names contain ah, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%AH%';

SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%Ah%';

SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%aH%';

SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%ah%';

-- Example 4: Find customers whose names start with P and end with a, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE 'p%a';

-- Example 5: Find customers whose names do not start with R or r.
SELECT * FROM zomato_customers
WHERE customer_name NOT ILIKE'R%';

SELECT * FROM zomato_customers
WHERE customer_name NOT ILIKE'r%';

-- Level 1 – Basic
-- 1. Find customers whose names start with a, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE 'a%';
-- 2. Find customers whose names end with a, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%a';
-- 3. Find customers whose names contain rah, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%rah%';
-- 4. Find customers whose names contain AN, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE '%AN%';
-- Level 2 – Intermediate
-- 5. Find customers whose names do not start with r, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name NOT ILIKE 'r%';
-- 6. Find customers whose names do not contain ha, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name NOT ILIKE '%ha%';
-- 7. Find Gold members whose names start with p, regardless of case.
SELECT * FROM zomato_customers
WHERE membership_type='Gold' AND customer_name ILIKE 'p%';
-- 8. Find customers whose names start with s or r, regardless of case.
SELECT * FROM zomato_customers
WHERE customer_name ILIKE 'r%' OR customer_name ILIKE 's%';
-- Level 3 – Data Analyst thinking
-- 9. Find Active customers whose names contain a, regardless of case.
SELECT * FROM zomato_customers
WHERE account_status = 'Active' AND customer_name ILIKE '%a%';
-- 10. Find Gold members whose names do not end with a, regardless of case.
SELECT * FROM zomato_customers
WHERE membership_type = 'Gold' AND customer_name NOT ILIKE '%a';


-- Combined Filtering
-- What is Combined Filtering?
-- Combined filtering means using multiple SQL conditions
-- and operators together to get specific records from a table.
-- In real-world Data Analyst work, we rarely filter data using only one condition.
-- For example, Zomato wants to find:
-- - Customers from Pune or Mumbai.
-- - Who have Gold membership.
-- - Whose spending is above ₹10,000.
-- We can combine all these conditions in one query.

-- 1.Combining IN + BETWEEN
-- Example 1: Find customers from Pune or Mumbai whose spending is between ₹5,000 and ₹20,000.
SELECT * FROM zomato_customers
WHERE city IN ('Pune','Mumbai') and total_spent BETWEEN 5000 AND 20000;

-- 2.Combining NOT IN + LIKE
-- Example 2: Find customers who are not from Pune or Nashik and whose names start with R.
SELECT * FROM zomato_customers
WHERE city NOT IN ('Pune','Nashik') AND customer_name LIKE 'R%';

-- 3.Combining ILIKE + AND
-- Example 3: Find Active customers whose names contain a, regardless of uppercase or lowercase.
SELECT * FROM zomato_customers
WHERE account_status = 'Active' AND customer_name ILIKE '%A%';

-- 4.Combining multiple conditions with parentheses

--   Suppose Zomato wants customers who:
-- - Are from Pune or Mumbai.
-- - Have Gold membership.
-- - Have placed more than 30 orders.
SELECT * FROM zomato_customers
WHERE (city = 'Pune'OR city = 'Mumbai') AND membership_type = 'Gold' AND total_orders>30;

-- Example 4: Find Gold or Silver members who spent more than ₹10,000.
SELECT * FROM zomato_customers
WHERE membership_type IN('Gold','Silver') AND total_spent>10000;

-- Example 5: Find customers who are Active, not from Nashik, and whose age is outside 22–30.
SELECT * FROM zomato_customers
WHERE account_status = 'Active' AND city NOT IN ('Nashik') AND age NOT BETWEEN 22 AND 30;

-- Example 6: Find customers whose names start with A or R, regardless of case, and who have Gold membership.
SELECT * FROM zomato_customers
WHERE (customer_name ILIKE 'A%' OR customer_name ILIKE 'R%') AND membership_type='Gold';

-- Level 1 – Basic
-- 1. Find customers from Pune or Mumbai who have Gold membership.
SELECT * FROM zomato_customers
WHERE (city='Pune'OR city='Mumbai') AND membership_type='Gold';
-- 2. Find customers whose age is between 22 and 30 and whose account status is Active.
SELECT * FROM zomato_customers
WHERE age BETWEEN 22 AND 30 AND account_status='Active';
-- 3. Find customers who are not from Nashik or Nagpur and have spent more than ₹10,000.
SELECT * FROM zomato_customers
WHERE city NOT IN('Nashik','Nagpur') AND total_spent>10000;
-- Level 2 – Intermediate
-- 4. Find Gold or Silver members whose total orders are between 30 and 80.
SELECT * FROM zomato_customers
WHERE membership_type IN ('Gold','Silver') And total_orders BETWEEN 30 AND 80;
-- 5. Find customers whose names start with A or R (case-insensitive) and whose city is Pune.
SELECT * FROM zomato_customers
WHERE (customer_name ILIKE 'a%' OR customer_name ILIKE 'r%') AND city = 'Pune';
-- 6. Find Active customers whose spending is outside ₹5,000–₹15,000.
SELECT * FROM zomato_customers
WHERE account_status='Active' AND total_spent NOT BETWEEN 5000 AND 15000;
-- 7. Find customers whose names do not contain a (case-insensitive) and whose membership is Gold or Silver.
SELECT * FROM zomato_customers
WHERE customer_name NOT ILIKE '%a%' AND membership_type IN ('Gold','Silver');
-- Level 3 – Data Analyst thinking
-- 8. Find Gold members from Pune or Mumbai whose age is between 22 and 30 and whose total orders are above 40.
SELECT * FROM zomato_customers
WHERE membership_type='Gold'
AND (city = 'Pune' OR city ='Mumbai') 
AND age BETWEEN 22 AND 30
AND total_orders>40;
-- 9. Find Active customers who are not from Pune or Nashik, whose spending
--    is above ₹10,000, and whose names start with S or R (case-insensitive).
SELECT * FROM zomato_customers
WHERE account_status='Active'
AND city NOT IN ('Pune','Nashik')
AND total_spent>10000 
AND (customer_name ILIKE 'S%' OR customer_name ILIKE 'r%');
-- 10. Find customers who:
-- - Have Gold membership.
-- - Are not from Mumbai.
-- - Have total orders between 20 and 70.
-- - Have names that do not end with a (case-insensitive).
SELECT * FROM zomato_customers
WHERE membership_type='Gold'
AND city NOT IN ('Mumbai')
AND total_orders BETWEEN 20 AND 70
AND customer_name NOT ILIKE '%a';

