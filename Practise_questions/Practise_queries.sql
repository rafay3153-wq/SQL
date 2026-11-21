-- Database Systems Lab Mid
-- Schema: Oracle. Table name used throughout: Empraf1

-- Q1: Construct Employee table (unique ID, name mandatory)
CREATE TABLE Empraf1 (
    EmpID      INT PRIMARY KEY,
    EmpName    VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    Job        VARCHAR(50),
    Salary     DECIMAL(10,2),
    Commission DECIMAL(10,2),
    HireDate   DATE
);

-- Q2: Insert at least 12 employees from at least 4 departments
-- (3+ with no commission, 2 hired before 2015)

INSERT ALL
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (101, 'Ali', 'Sales', 'Sales Manager', 75000, 5000, DATE '2012-03-15')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (102, 'Sara', 'HR', 'HR Manager', 68000, NULL, DATE '2014-06-20')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (103, 'Usman', 'IT', 'Software Developer', 80000, 3000, DATE '2018-01-10')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (104, 'Ayesha', 'Finance', 'Accountant', 60000, NULL, DATE '2013-09-05')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (105, 'Hamza', 'Sales', 'Sales Executive', 45000, 2500, DATE '2019-04-12')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (106, 'Fatima', 'IT', 'Software Developer', 85000, 4000, DATE '2020-07-18')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (107, 'Bilal', 'HR', 'Recruiter', 50000, NULL, DATE '2016-11-22')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (108, 'Zainab', 'Finance', 'Financial Analyst', 72000, 2000, DATE '2021-02-14')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (109, 'Ahmed', 'Sales', 'Sales Executive', 47000, 1500, DATE '2017-08-09')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (110, 'Aslam', 'IT', 'Database Administrator', 78000, NULL, DATE '2022-05-16')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (111, 'Usama', 'Finance', 'Accountant', 62000, 1000, DATE '2015-12-01')
    INTO Empraf1 (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
    VALUES (112, 'Maham', 'HR', 'Training Officer', 55000, NULL, DATE '2023-03-25')
SELECT * FROM DUAL;
COMMIT;

-- Q3: Display all records
SELECT * FROM Empraf1;

-- Q4: Name and yearly salary under the heading "Yearly Pay"
SELECT EmpName, Salary * 12 AS "Yearly Pay"
FROM Empraf1;

-- Q5: Sales or HR employees earning more than 60000
SELECT *
FROM Empraf1
WHERE Department IN ('Sales', 'HR')
  AND Salary > 60000;

-- Q6: Employees whose name has 'a' as its second character
SELECT *
FROM Empraf1
WHERE LOWER(EmpName) LIKE '_a%';

-- Q7: Hired between 1 Jan 2015 and 31 Dec 2020, most recent first
SELECT *
FROM Empraf1
WHERE HireDate >= DATE '2015-01-01'
  AND HireDate <  DATE '2021-01-01'
ORDER BY HireDate DESC;

-- Q8: Employees who do not receive any commission
SELECT *
FROM Empraf1
WHERE Commission IS NULL;

-- Q9: Insert two more employees with today's date, commission blank
INSERT INTO Empraf1
    (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
VALUES
    (113, 'Talha', 'Finance', 'Financial Analyst', 48000, NULL, SYSDATE);

INSERT INTO Empraf1
    (EmpID, EmpName, Department, Job, Salary, Commission, HireDate)
VALUES
    (114, 'Shehryar', 'HR', 'HR Assistant', 52000, NULL, SYSDATE);

-- Q10: 8% salary increase for the IT department
UPDATE Empraf1
SET Salary = Salary * 1.08
WHERE Department = 'IT';

-- Q11: Change job and department of one employee (by EmpID)
UPDATE Empraf1
SET Job = 'Senior Analyst',
    Department = 'Finance'
WHERE EmpID = 103;

-- Q12: Name in capital letters with number of characters
SELECT UPPER(EmpName) AS "Employee Name",
       LENGTH(EmpName) AS "Number of Characters"
FROM Empraf1;

-- Q13: Name and total earning (salary + commission), NULL commission treated as 0
SELECT EmpName,
       Salary + NVL(Commission, 0) AS "Total Earning"
FROM Empraf1;

-- Q14: Name, hire date, complete months served, six-month review date
SELECT EmpName,
       HireDate,
       TRUNC(MONTHS_BETWEEN(SYSDATE, HireDate)) AS "Months Served",
       ADD_MONTHS(HireDate, 6) AS "Six-Month Review Date"
FROM Empraf1;

-- Q15: Hire date in the form: Monday, 5th March 2018
SELECT EmpName,
       TO_CHAR(HireDate, 'FMDay, DDth Month YYYY') AS "Formatted Hire Date"
FROM Empraf1;

-- Q16: Per department: employee count, total, average and highest salary
SELECT Department,
       COUNT(*)    AS "Number of Employees",
       SUM(Salary) AS "Total Salary",
       AVG(Salary) AS "Average Salary",
       MAX(Salary) AS "Highest Salary"
FROM Empraf1
GROUP BY Department;

-- Q17: Departments with more than two employees and average salary above 55000
SELECT Department,
       COUNT(*)    AS "Number of Employees",
       AVG(Salary) AS "Average Salary"
FROM Empraf1
GROUP BY Department
HAVING COUNT(*) > 2
   AND AVG(Salary) > 55000;

-- Q18: Department/job combinations for employees hired after 2012,
--      with count and total salary, biggest total first
SELECT Department,
       Job,
       COUNT(*)    AS "Number of Employees",
       SUM(Salary) AS "Total Salary"
FROM Empraf1
WHERE HireDate >= DATE '2013-01-01'
GROUP BY Department, Job
ORDER BY SUM(Salary) DESC;

-- Q19: Highest average salary among departments (value only)
SELECT MAX(AvgSalary) AS "Highest Average Salary"
FROM (
    SELECT AVG(Salary) AS AvgSalary
    FROM Empraf1
    GROUP BY Department
);

-- Q20: New table HighEarners (ID, name, salary) for salary above 70000
CREATE TABLE HighEarners AS
SELECT EmpID, EmpName, Salary
FROM Empraf1
WHERE Salary > 70000;

-- Q21: Add Grade column (2 chars, only A/B/C) and make ID unique (primary key)
ALTER TABLE HighEarners
ADD Grade VARCHAR2(2);

ALTER TABLE HighEarners
ADD CONSTRAINT chk_grade
CHECK (Grade IN ('A', 'B', 'C'));

ALTER TABLE HighEarners
ADD CONSTRAINT pk_highEarners
PRIMARY KEY (EmpID);

-- Q22: Delete employees hired before 2010 with no commission,
--      make it permanent, then drop HighEarners
DELETE FROM Empraf1
WHERE HireDate < DATE '2010-01-01'
  AND Commission IS NULL;

COMMIT;

DROP TABLE HighEarners;
