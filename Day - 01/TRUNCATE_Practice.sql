-- What is TRUNCATE?
-- TRUNCATE is a SQL command used to remove all
-- records from a table while keeping the table structure intact.
-- Syntax of truncate is = TRUNCATE TABLE table_name;
CREATE TABLE truncate_demo(
	user_id SERIAL PRIMARY KEY, 
 -- SERIAL automatically generates an ID when you insert a row without specifying user_id.
	user_name VARCHAR(50) NOT NULL,
	city VARCHAR(50),
	mobile_no VARCHAR(10) NOT NULL
);

SELECT * FROM truncate_demo;

INSERT INTO truncate_demo
	(user_name, city, mobile_no) -- only write the section you give hear user id is 
	                             -- self generate using serial so we dont need to give hear other wise it give error
VALUES
	('rahul', 'nashik', '7768036994'),
	('amar', 'pune', '7768039694'),
	('shubham', 'beed', '7787036994'),
	('atul', 'akole', '7768000994'),
	('sarthak', 'haidrabad', '7948036994'),
	('darshan', 'jalgao', '7775836994'),
	('vaibhav', 'pune', '7768030294'),
	('akshay', 'nashik', '7768036914'),
	('akash', 'kasoda', '7768136994'),
	('vishal', 'mumbai', '7738036994'),
	('harshad', 'nashik', '7778036994'),
	('sanket', 'mumbai', '7768036954');

SELECT * FROM truncate_demo;	

-- Level 1 – Basic understanding
-- 1. Write a query to count all records in truncate_demo.
SELECT COUNT(*) FROM truncate_demo;
-- 2. Write a query to display only the user_name and city columns.
SELECT user_name ,city FROM truncate_demo;
-- 3. Write a query to delete all records from the table using TRUNCATE.
TRUNCATE truncate_demo;
-- 4. After TRUNCATE, write a query to verify whether the records are removed.
SELECT * FROM truncate_demo;
-- Level 2 – ID sequence practice
-- 5. Insert two new users after normal TRUNCATE. Check the generated IDs.
INSERT INTO truncate_demo(user_name,city,mobile_no)
VALUES
('Rahul','Nashik','7768036994'),
('Amar','Pune','7787036994');
-- 6. Use TRUNCATE ... RESTART IDENTITY to reset the table.
TRUNCATE truncate_demo
RESTART IDENTITY;
-- 7. Insert two new users again. Check whether their IDs restart from 1.
INSERT INTO truncate_demo(user_name,city,mobile_no)
VALUES
('Raj','Pune','5627650586'),
('ram','Nashik','9880846793');
-- Level 3 – Transaction practice
SELECT * FROM truncate_demo;
-- 8. Insert three new users.
INSERT INTO truncate_demo(user_name,city,mobile_no)
VALUES
	('rahul', 'nashik', '7768036994'),
	('amar', 'pune', '7768039694'),
	('shubham', 'beed', '7787036994');
-- 9. Execute BEGIN and then TRUNCATE the table.
BEGIN;
TRUNCATE truncate_demo;
-- 10. Execute ROLLBACK.
ROLLBACK;
-- 11. Verify whether your three records have returned.
SELECT * FROM truncate_demo;
-- Level 4 – Conceptual questions
-- 12. Can we use WHERE with TRUNCATE?
-- NO we cant use
-- 13. Does TRUNCATE delete the table structure?
-- no only records inside the table
-- 14. What is the difference between TRUNCATE and TRUNCATE ... RESTART IDENTITY?
-- in normal truncate if we already use seeiyal then the next no will start from the previou deleted no
-- restart identity restrt the no from the begining 
-- 15. Can we recover truncated records using ROLLBACK in PostgreSQL?
-- if we use begin first then truncate then it posible to recover records using rollback without begin it not possible


-- 2. CASCADE
-- Meaning: When you truncate a table, PostgreSQL also 
-- truncates other tables that have foreign-key dependencies on it.


-- parent table
CREATE TABLE demo_students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);
SELECT * FROM demo_students;

-- child table
CREATE TABLE demo_fees (
    fee_id INT PRIMARY KEY,
    student_id INT REFERENCES demo_students(student_id),
    amount NUMERIC(10,2)
);
SELECT * FROM demo_fees;

INSERT INTO demo_students VALUES
(1, 'Rahul'),
(2, 'Amit');

INSERT INTO demo_fees VALUES
(101, 1, 25000),
(102, 2, 20000);

SELECT * FROM demo_students;
SELECT * FROM demo_fees;

TRUNCATE TABLE demo_students CASCADE; 
-- it remove both table information/entries becouse this to table are connected usein same key like 
-- primary kye using  student_id or referance