-- Lab 09: Manipulating Data using DML Statements
-- Schema: Oracle HR

-- Task 1: increase commission percentage by 5% for department 80
-- (adds 0.05 to commission_pct; for a relative 5% increase use commission_pct * 1.05)
UPDATE employees
SET commission_pct = commission_pct + 0.05
WHERE department_id = 80;

-- Task 2: insert yourself as an employee (replace the values with your own details)
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id)
VALUES (300, 'Rafay', 'YourLastName', 'RAFAY', SYSDATE, 'IT_PROG');

-- Task 3: insert Network Operations department located in Africa

INSERT INTO departments (department_id, department_name, location_id)
SELECT 280, 'Network Operations', MIN(l.location_id)
FROM locations l
JOIN countries c ON l.country_id = c.country_id
JOIN regions r   ON c.region_id = r.region_id
WHERE r.region_name = 'Africa';

-- Task 4: move Sales department to London
UPDATE departments
SET location_id = (SELECT location_id FROM locations WHERE city = 'London')
WHERE department_name = 'Sales';

-- Task 5: delete all employees who work for Steven King

DELETE FROM employees
WHERE manager_id = (SELECT employee_id
                    FROM employees
                    WHERE first_name = 'Steven' AND last_name = 'King');

-- Task 6: delete yourself as an employee
DELETE FROM employees
WHERE employee_id = 300;


