-- What is DROP TABLE?
-- DROP TABLE is a SQL command used to permanently
-- remove a table, including its structure and data.

-- DROP TABLE IF EXISTS
-- Suppose you execute DROP TABLE twice. 
-- The second execution normally gives an error because the table is already deleted.
-- To avoid that:
-- DROP TABLE IF EXISTS truncate_demo;
-- This tells PostgreSQL:
-- "Drop this table if it exists. Otherwise,
-- don't raise an error just because it is missing."

-- DROP TABLE CASCADE
-- Suppose demo_fees references demo_students through a foreign key.
-- If you want to drop the parent table and
-- also remove dependent database objects, you can use:
-- DROP TABLE demo_students CASCADE;
-- Be careful: this removes the table and dependent objects, including the foreign-key 
-- constraint in the child table. It does not automatically drop the child table itself.

/*- DELETE = Remove selected or all records.
- TRUNCATE = Remove all records quickly.
- DROP = Remove the entire table.*/

CREATE TABLE drop_demo(
	user_id SERIAL PRIMARY KEY, 
 -- SERIAL automatically generates an ID when you insert a row without specifying user_id.
	user_name VARCHAR(50) NOT NULL,
	city VARCHAR(50),
	mobile_no VARCHAR(10) NOT NULL
);

SELECT * FROM drop_demo;

INSERT INTO drop_demo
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


-- 2. DROP TABLE – Practical exercise
-- Use only your demo tables for this exercise.
SELECT * FROM drop_demo;
-- Q1. Display the structure/data of demo_students.
SELECT * FROM drop_demo;
-- Q2. Drop the drop_demo table.
DROP TABLE drop_demo;

-- Q3. Verify that drop_demo no longer exists.
SELECT * FROM drop_demo;
-- Q4. Drop demo_students using IF EXISTS.
DROP TABLE IF EXISTS drop_demo;
-- Q5. Execute the same DROP query again. Does it give an error?
DROP TABLE drop_demo; -- yes it five error=table drop_demo does not exist
-- Q6. Explain the difference between DROP TABLE and TRUNCATE TABLE in your own words.
-- drop remove entire table with structure and data truncate only remove data inside tacle

