CREATE TABLE Schoole_1(
	employee_id INT PRIMARY KEY,
	first_name VARCHAR(20) NOT NULL,
	last_name VARCHAR(20),
	email VARCHAR(20),
	department VARCHAR(20),
	salary NUMERIC(10, 2),
	joining_date VARCHAR(20),
	age int
);

SELECT * FROM Schoole_1

COPY
Schoole_1(employee_id, first_name, last_name, email, department, salary, joining_date, age)
FROM 'C:\Users\Owner\Downloads\New folder\employee_data with error.csv'
DELIMITER','
CSV HEADER;