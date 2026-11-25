-- Lab Task 1
-- Display last name and hire date of employees working in the same department
-- as the employee whose last name is entered by the user (excluding that employee).
SELECT last_name, hire_date
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM employees
    WHERE last_name = 'Zlotkey'
)
AND last_name <> 'Zlotkey';

-- Lab Task 2
-- Display employee number, last name, and salary of employees earning more than
-- the average salary. Sort by ascending salary.
SELECT employee_id, last_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary ASC;

-- Lab Task 3
-- Display department number, last name, and job ID for every employee in the
-- Executive department.
SELECT department_id, last_name, job_id
FROM employees
WHERE department_id = (
    SELECT department_id
    FROM departments
    WHERE department_name = 'Executive'
);

-- Lab Task 4
-- Find departments where maximum salary is 7000 or above. Employees in those
-- departments must have completed one or more jobs. Return all department fields.
SELECT *
FROM departments
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING MAX(salary) >= 7000
    AND COUNT(*) >= 1
);

-- Lab Task 5
-- Find employees whose department is located in London. Display first name,
-- last name, salary, and department ID.
SELECT first_name, last_name, salary, department_id
FROM employees
WHERE department_id IN (
    SELECT department_id
    FROM departments
    WHERE location_id IN (
        SELECT location_id
        FROM locations
        WHERE city = 'London'
    )
);

-- Lab Task 6
-- Display the last name and salary of every employee who reports to King.
SELECT last_name, salary
FROM employees
WHERE manager_id IN (
    SELECT employee_id
    FROM employees
    WHERE last_name = 'King'
);
