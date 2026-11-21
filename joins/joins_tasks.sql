-- Lab 06: Displaying Data from Multiple Tables Using Joins
-- Schema: Oracle HR

-- Task 1
SELECT location_id, street_address, city, state_province, country_name
FROM locations NATURAL JOIN countries;

-- Task 2 (outer join so employees without a department still appear)
SELECT e.last_name, e.department_id, d.department_name
FROM employees e
LEFT OUTER JOIN departments d
  ON e.department_id = d.department_id;

-- Task 3
SELECT e.*
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l   ON d.location_id = l.location_id
JOIN countries c   ON l.country_id = c.country_id
JOIN regions r     ON c.region_id = r.region_id
WHERE d.department_name = 'Sales'
  AND r.region_name = 'Africa';

-- Task 4
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name,
       m.first_name || ' ' || m.last_name AS manager_name,
       l.city
FROM employees e
JOIN employees m   ON e.manager_id = m.employee_id
JOIN departments d ON e.department_id = d.department_id
JOIN locations l   ON d.location_id = l.location_id;

-- Task 5
SELECT j.job_title,
       d.department_name,
       e.first_name || ' ' || e.last_name AS employee_name,
       e.hire_date
FROM employees e
JOIN jobs j        ON e.job_id = j.job_id
JOIN departments d ON e.department_id = d.department_id
WHERE EXTRACT(YEAR FROM e.hire_date) = 2001;

-- Task 6
SELECT e.last_name, e.job_id, e.department_id, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l   ON d.location_id = l.location_id
WHERE l.city = 'Toronto';
