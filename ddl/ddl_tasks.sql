-- Lab 10: Using DDL Statements to Create and Manage Tables
-- Schema: Oracle HR

-- Task 1: create and populate DEPT2 from DEPARTMENTS
CREATE TABLE dept2 AS
SELECT department_id, department_name
FROM departments;

-- Task 2: create EMPLOYEES2 with renamed columns
CREATE TABLE employees2 (id, first_name, last_name, salary, dept_id) AS
SELECT employee_id, first_name, last_name, salary, department_id
FROM employees;

-- Task 3: insert one row into EMPLOYEES2
INSERT INTO employees2 VALUES (500, 'Ali', 'Khan', 5000, 10);

-- Task 4: change data type of first_name
-- (kept before the DROP so the table still exists)
ALTER TABLE employees2 MODIFY (first_name VARCHAR2(50));

-- Task 3 (continued): drop EMPLOYEES2
DROP TABLE employees2;
