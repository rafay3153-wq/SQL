-- Lab 04: Single Row Functions
-- Schema: Oracle HR

-- Task 1
SELECT employee_id, last_name, salary,
       ROUND(salary * 1.155) AS "New Salary"
FROM employees;

-- Task 2
SELECT INITCAP(last_name) AS "Last Name",
       LENGTH(last_name) AS "Name Length"
FROM employees
WHERE last_name LIKE 'J%'
   OR last_name LIKE 'A%'
   OR last_name LIKE 'M%'
ORDER BY last_name;

-- Task 2 (prompt version; run as script with F5)
SELECT INITCAP(last_name) AS "Last Name",
       LENGTH(last_name) AS "Name Length"
FROM employees
WHERE last_name LIKE '&start_letter%'
ORDER BY last_name;

-- Task 3
SELECT last_name,
       ROUND(MONTHS_BETWEEN(SYSDATE, hire_date)) AS MONTHS_WORKED
FROM employees
ORDER BY MONTHS_WORKED;

-- Task 4
SELECT last_name,
       NVL(TO_CHAR(salary * commission_pct), 'No Commission') AS COMM
FROM employees;
