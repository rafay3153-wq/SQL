-- ============================================================
-- Lab 11: Indexes, Views, and Data Control Language
-- Graded Lab Tasks
-- ============================================================


-- ------------------------------------------------------------
-- Lab Task 1
-- Create an index on the PHONE_NUMBER attribute of the
-- Employees table.
-- ------------------------------------------------------------
CREATE INDEX employee_phone_index ON employees(phone_number);


-- ------------------------------------------------------------
-- Lab Task 2
-- Create a view that extracts all the details of employees
-- that belong to the Finance department.
-- ------------------------------------------------------------
CREATE VIEW dept_employee_view AS
SELECT e.*
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';


-- ------------------------------------------------------------
-- Lab Task 3
-- Modify the view from Task 2 so that it extracts all the
-- details of employees that belong to the Sales department.
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW dept_employee_view AS
SELECT e.*
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Sales';


-- ------------------------------------------------------------
-- Lab Task 4
-- Create a user with your own name, grant SELECT and DELETE
-- on the employees table, select some rows, revoke all the
-- privileges, and try to select rows again.
-- ------------------------------------------------------------

-- Step 1: Connect as an administrator (e.g. SYSTEM) and create the user
CREATE USER rafay IDENTIFIED BY rafay123;

-- The user needs permission to log in
GRANT CREATE SESSION TO rafay;

-- Step 2: Grant SELECT and DELETE on the employees table
-- (employees is owned by the HR schema; change HR if yours differs)
GRANT SELECT, DELETE ON hr.employees TO rafay;

-- Step 3: Connect as the new user and select some rows
CONNECT rafay/rafay123
SELECT employee_id, first_name, last_name
FROM hr.employees
WHERE ROWNUM <= 5;

-- Step 4: Reconnect as the owner/administrator and revoke all privileges
CONNECT hr
REVOKE ALL ON employees FROM rafay;

-- Step 5: Connect as the user again and try to select rows
CONNECT rafay/rafay123
SELECT employee_id, first_name, last_name
FROM hr.employees
WHERE ROWNUM <= 5;
-- Expected result: ORA-00942: table or view does not exist
