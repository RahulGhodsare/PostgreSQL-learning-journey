-- CREATE TABLE table_name (
--     column_name DATA_TYPE,
--     column_name DATA_TYPE
-- );


CREATE TABLE students_practice(
	student_id INT PRIMARY KEY,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50),
	age INT,
	city VARCHAR(50),
	course VARCHAR(50),
	fees NUMERIC(10,2)
);

SELECT * FROM students_practice;

-- INSERT INTO command
-- Now we will add students to our table.
-- 1. What is INSERT INTO?
-- INSERT INTO is used to add new records (rows) into an existing table.

-- For example, we want to add Rahul's information.

INSERT INTO students_practice
(student_id, first_name, last_name, age, city, course, fees)
VALUES
(1, 'Rahul', 'Sharma', 22, 'Pune', 'Data Science', 25000);

INSERT INTO students_practice
(student_id, first_name, last_name, age, city, course, fees)
VALUES
(2, 'Amit', 'Patil', 21, 'Nashik', 'Python', 15000.00),
(3, 'Priya', 'Shah', 23, 'Mumbai', 'Data Analytics', 20000.00),
(4, 'Sneha', 'Jadhav', 22, 'Pune', 'Cybersecurity', 18000.00),
(5, 'Rohan', 'More', 24, 'Nashik', 'Data Science', 30000.00);

SELECT * FROM students_practice;

CREATE TABLE employee(
	employee_id INT PRIMARY KEY,
	employee_name VARCHAR(50) NOT NULL,
	department VARCHAR(50),
	salary NUMERIC(10,2),
	city VARCHAR(50)
);

SELECT * FROM employee;

INSERT INTO employee(employee_id, employee_name, department, salary, city)
VALUES
	(103, 'Vikram', 'Finance', 40000, 'Nashik'),
	(102, 'Neha', 'HR', 30000, 'mumbai'),
	(101,'Akash', 'IT', 35000, 'pune');
	
	

--To update any column name and structure we use ALTER TABLE NOT UPDATE
--UPDATE IS used to update anything inside table not table structure

-- UPDATE and ALTER TABLE are different commands.
-- - UPDATE changes existing data inside rows.
-- - ALTER TABLE changes the structure of a table, such as column names.

ALTER TABLE employee
RENAME COLUMN rmployee_name to employee_name; 

-- Part 1. What is WHERE?
-- Imagine your employee table contains 100 employees.
-- You want to find only employees who earn more than ₹30,000.
-- Do you need to display all 100 employees?
-- No!
-- You need to filter the records and display only matching employees.
-- This is exactly what the WHERE clause does.
-- Definition: WHERE is used to filter records based on a specified condition.

UPDATE students_practice
SET last_name = 'Ghodsare'
WHERE student_id=1;

SELECT * FROM students_practice;


-- 4. Your practical assignment
-- Use your existing employee table.
-- Q1. Change Akash's salary to 45000.
-- Q2. Change Neha's city to Pune.
-- Q3. Change Vikram's department to IT.
-- Q4. Change Akash's salary to 50000 and city to Mumbai in a single query.
-- Q5. Display all employee records after updating.
SELECT * FROM employee;

UPDATE employee
SET salary=45000
WHERE employee_id=101;

UPDATE employee
SET city='Pune'
WHERE employee_name='Neha';

UPDATE employee
SET department='IT'
WHERE employee_name='Vikram';

UPDATE employee
SET salary=50000, city='Mumbai'
WHERE employee_id=101;

SELECT * FROM employee
WHERE employee_id=101;

SELECT employee_id FROM employee
WHERE salary=50000;


-- 1. What is DELETE?
-- The DELETE command is used to remove existing records (rows) from a table.
-- For example, imagine an employee leaves a company. We want to remove that employee's record from the employee table.
-- We use DELETE.
SELECT * FROM employee;

DELETE FROM employee
WHERE employee_id=102;

DELETE FROM employee
WHERE employee_id=102
RETURNING*;

-- Beginner questions
-- Q1. Delete employee Akash using employee ID.
-- Q2. Delete employee Neha using employee name.
-- Intermediate questions
-- Q3. Delete employees whose salary is less than 35000.
-- Q4. Delete employees who belong to the Finance department.
-- Advanced beginner question
-- Q5. Write a DELETE query that removes an employee with ID 103 and displays the deleted record using RETURNING *.

DELETE FROM employee
WHERE employee_id=101;

SELECT * FROM employee;

DELETE FROM employee
WHERE employee_name='Neha';

DELETE FROM employee
WHERE salary<35000;

DELETE FROM employee
WHERE department = 'Finance';

DELETE FROM employee
WHERE employee_id=103
RETURNING*;

DELETE FROM employee
WHERE employee_id = 101
RETURNING employee_id,employee_name;

SELECT * FROM employee;

SELECT * FROM employee
WHERE salary>30000;

SELECT * FROM students_practice
WHERE city != 'Nashik';

SELECT * FROM employee
WHERE salary <30000;

SELECT * FROM students_practice
WHERE fees>20000;

SELECT * FROM students_practice
WHERE age>20;

SELECT * FROM students_practice
WHERE age>10;

SELECT * FROM employee;

INSERT INTO employee(employee_id, employee_name, department, salary, city)
VALUES
	(104, 'Rahul', 'IT', 95000, 'Nashik'),
	(105, 'Amar', 'AI&DS', 75000, 'Beed');

-- 4. Practical exercises 💻
-- Write and execute these queries in pgAdmin.
-- Using the employee table:
SELECT * FROM employee;
-- 1. Find employees who work in IT AND earn more than ₹30,000.
SELECT * FROM employee
WHERE department='IT' AND salary>30000;

-- 2. Find employees who work in HR OR Finance.
SELECT * FROM employee
WHERE department='HR' OR department='Finance';

-- 3. Find employees who live in Pune AND earn less than ₹50,000.
SELECT * FROM employee
WHERE city='pune' AND salary<50000;
-- 4. Find employees who do NOT work in HR.
SELECT * FROM employee
WHERE NOT department = 'HR';
SELECT * FROM employee
WHERE department !='HR';
-- 5. Find employees who work in IT OR earn more than ₹35,000.
SELECT * FROM employee
WHERE department='IT' OR salary > 35000;
-- Using the students_practice table:
SELECT * FROM students_practice
-- 6. Find students from Pune AND enrolled in Data Science.
SELECT * FROM students_practice
WHERE city='Pune' AND course = 'Data Science';
-- 7. Find students from Mumbai OR Nashik.
SELECT * FROM students_practice
WHERE city='Mumbai' OR city='Nashik';
-- 8. Find students whose age is greater than 20 AND fees are less than ₹30,000.
SELECT * FROM students_practice
WHERE age>20 AND fees<30000;

SELECT *
FROM employee
WHERE department = 'IT'
AND (salary > 35000 OR city = 'pune');

