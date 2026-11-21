-- Lab 02: Retrieving Data Using the SQL SELECT Statement
-- Schema: Oracle HR

-- Task 1
SELECT employee_id, last_name, job_id, hire_date AS STARTDATE
FROM employees;

-- Task 2
SELECT last_name || ', ' || job_id AS "Employee and Title"
FROM employees;

-- Task 3
SELECT DISTINCT job_id
FROM employees;

-- Task 4
SELECT first_name || ' ' || last_name AS "Name"
FROM employees;

-- Task 5
SELECT first_name, salary * 12 AS "Annual Salary"
FROM employees;

-- Task 6
DESCRIBE departments;
