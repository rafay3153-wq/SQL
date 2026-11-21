-- Lab 05: Reporting Aggregated Data Using the Group Functions
-- Schema: Oracle HR

-- Task 1
SELECT ROUND(MAX(salary)) AS "Maximum",
       ROUND(MIN(salary)) AS "Minimum",
       ROUND(SUM(salary)) AS "Sum",
       ROUND(AVG(salary)) AS "Average"
FROM employees;

-- Task 2
SELECT job_id, COUNT(*) AS "Employees"
FROM employees
GROUP BY job_id;

-- Task 3
SELECT COUNT(DISTINCT manager_id) AS "Number of Managers"
FROM employees;

-- Task 4
SELECT MAX(salary) - MIN(salary) AS DIFFERENCE
FROM employees;

-- Task 5
SELECT manager_id, MIN(salary)
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING MIN(salary) > 6000
ORDER BY MIN(salary) DESC;

-- Task 6
SELECT job_id AS "Job",
       SUM(DECODE(department_id, 20, salary)) AS "Dept 20",
       SUM(DECODE(department_id, 50, salary)) AS "Dept 50",
       SUM(DECODE(department_id, 80, salary)) AS "Dept 80",
       SUM(DECODE(department_id, 90, salary)) AS "Dept 90",
       SUM(salary) AS "Total"
FROM employees
WHERE department_id IN (20, 50, 80, 90)
GROUP BY job_id;
