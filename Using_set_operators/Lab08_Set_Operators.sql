-- ============================================================
-- Lab 08: Using the Set Operators (Oracle SQL, HR schema)
-- Graded Lab Tasks
-- ============================================================


-- ------------------------------------------------------------
-- Lab Task 1
-- Display the ID and name of countries that have no
-- departments located in them.
-- ------------------------------------------------------------
SELECT country_id, country_name
FROM countries
MINUS
SELECT c.country_id, c.country_name
FROM countries c
JOIN locations l ON c.country_id = l.country_id
JOIN departments d ON l.location_id = d.location_id;


-- ------------------------------------------------------------
-- Lab Task 2
-- Display a list of department IDs for departments that do
-- not contain the job ID ST_CLERK.
-- ------------------------------------------------------------
SELECT department_id
FROM departments
MINUS
SELECT department_id
FROM employees
WHERE job_id = 'ST_CLERK';


-- ------------------------------------------------------------
-- Lab Task 3
-- Display the department ID and department name for the
-- Sales and Accounts departments.
-- ------------------------------------------------------------
SELECT department_id, department_name
FROM departments
WHERE department_name = 'Sales'
UNION
SELECT department_id, department_name
FROM departments
WHERE department_name = 'Accounting';


-- ------------------------------------------------------------
-- Lab Task 4
-- Display the ID and name of departments that have no
-- employees working in them.
-- ------------------------------------------------------------
SELECT department_id, department_name
FROM departments
MINUS
SELECT d.department_id, d.department_name
FROM departments d
JOIN employees e ON e.department_id = d.department_id;


-- ------------------------------------------------------------
-- Lab Task 5
-- Display the job ID and the department ID for departments
-- 10, 50, and 20, in that order.
-- The helper column "ord" guarantees the required order.
-- ------------------------------------------------------------
SELECT job_id, department_id
FROM (
    SELECT job_id, department_id, 1 AS ord FROM employees WHERE department_id = 10
    UNION
    SELECT job_id, department_id, 2 AS ord FROM employees WHERE department_id = 50
    UNION
    SELECT job_id, department_id, 3 AS ord FROM employees WHERE department_id = 20
)
ORDER BY ord;


-- ------------------------------------------------------------
-- Lab Task 6
-- Find all the employees who do not have managers.
-- ------------------------------------------------------------
SELECT employee_id, first_name, last_name
FROM employees
MINUS
SELECT employee_id, first_name, last_name
FROM employees
WHERE manager_id IS NOT NULL;
