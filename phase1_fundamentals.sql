/*
SQL practice for data analysis
Phase 1: database fundamentals and filtering
Database: MySQL 8.0
The employee records are synthetic.
*/

CREATE DATABASE IF NOT EXISTS sql_career_lab;
USE sql_career_lab;
SELECT DATABASE();

-- Phase 1: Database Fundamentals
-- Create the employees table

CREATE TABLE sql_career_lab.employees (
    employee_id INT,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

-- Inspect the employees table structure

DESCRIBE sql_career_lab.employees;
desc sql_career_lab.employees;
-- Insert the first employee record

INSERT INTO sql_career_lab.employees
    (employee_id, name, department, salary, joining_date)
VALUES
    (101, 'James', 'IT', 35000.50, '2026-01-15');

select * from sql_career_lab.employees;

-- Insert multiple employee records

INSERT INTO sql_career_lab.employees
    (employee_id, name, department, salary, joining_date)
VALUES
    (102, 'Sarah', 'HR', 45000, '2026-02-20'),
    (103, 'David', 'Finance', 60000, '2026-03-10'),
    (104, 'Emma', 'IT', 50000, '2026-04-12'),
    (105, 'Oliver', 'Sales', 29000, '2026-05-15'),
    (106, 'William', 'HR', 50001, '2026-06-20'),
    (107, 'Sophia', 'Finance', 40000, '2026-07-10');
select * from sql_career_lab.employees;

-- Verify the total number of employee records
SELECT COUNT(*) AS total_employees
FROM sql_career_lab.employees;

-- Retrieve all columns
SELECT *
FROM sql_career_lab.employees;

-- Retrieve specific columns
SELECT name, salary
FROM sql_career_lab.employees;

-- SQL Journey
-- Phase 1: Commercial Practice Dataset
-- Synthetic employee records
USE sql_career_lab;

CREATE TABLE phase1_employees (
    employee_id INT,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO phase1_employees
    (employee_id, name, department, salary, joining_date)
VALUES
    (101, 'James', 'IT', 35000.50, '2026-01-15'),
    (102, 'Sarah', 'HR', 45000, '2026-02-20'),
    (103, 'David', 'Finance', 60000, '2026-03-10'),
    (104, 'Emma', 'IT', 50000, '2026-04-12'),
    (105, 'Oliver', 'Sales', 29000, '2026-05-15'),
    (106, 'William', 'HR', 50001, '2026-06-20'),
    (107, 'Sophia', 'Finance', 40000, '2026-07-10'),
    (108, 'Sam', 'Sales', NULL, '2026-08-15'),
    (109, 'Ava', 'IT', 50000, '2025-12-31'),
    (110, 'Noah', NULL, 0, '2026-09-01'),
    (111, 'Mia', 'HR', 30000, '2026-10-05'),
    (112, 'Liam', '', 40000, '2026-01-01'),
    (113, 'Sara', 'Finance', NULL, NULL),
    (114, 'Zara', 'Sales', 60000, '2026-11-10'),
    (115, 'Alex', 'IT', 25000, '2026-12-01');

-- Verify the dataset
SELECT COUNT(*) AS total_records
FROM phase1_employees;

select * from phase1_employees;

-- Q01 · Basic — Display all accessible databases on your MySQL Server.
SHOW DATABASES;

-- Q02 · Basic — Select sql_career_lab and verify that it is the active database.
USE sql_career_lab; 
-- Q03 · Basic — Retrieve the names of all accessible tables in the practice database.
show tables;
-- Q04 · Basic — Inspect the structure of phase1_employees. Explain each field in the metadata output.
describe phase1_employees;
-- Q05 · Retrieve the complete CREATE TABLE definition for phase1_employees. Explain how this differs from DESCRIBE.
SHOW CREATE TABLE phase1_employees;
-- Q06 · Interview — Explain Database, DBMS, RDBMS, SQL and MySQL. Describe how a query travels from VS Code to MySQL Server and how the result is returned.
/*"1. Database — Where data is stored
A database is an organised collection of data that can be stored, accessed and managed efficiently.
A DBMS is a software system that enables users to create, retrieve, modify and manage data while supporting security, consistency and controlled access.
An RDBMS is a type of database management system that organises data into relational tables and supports relationships through keys, helping maintain data integrity and consistency.
SQL stands for Structured Query Language. It is a declarative language used to query, manipulate and define data within relational database management systems.
For example, in my practical SQL project, I use VS Code as my query editor, MySQL as my database management system and SQL to retrieve and manipulate data within my database."*/

 -- Q07 · Basic — Retrieve all columns and employee records.
select * from phase1_employees;

-- Q08 · Basic — Retrieve only employee ID, name and salary for a payroll report.
select * from phase1_employees;
select employee_id, name, salary from phase1_employees;


-- [ ]  **Q09 · Basic** — Retrieve employees working in the Finance department.
SELECT name, department from phase1_employees where department = "Finance";

-- 10 · Intermediate — Retrieve employees earning more than £40,000. Include name, department and salary.
select name, department, salary from phase1_employees where salary >40000;

-- Q11 · Intermediate — Retrieve employees earning £30,000 or less. Explain how missing salaries are treated.
select name, department, salary 
from phase1_employees 
where salary <= 30000;
-- Employees with a NULL salary are left out: NULL <= 30000 is unknown, and WHERE keeps only rows that are true.

-- Q12 · Intermediate — Retrieve employees who joined on or after 1 January 2026. Include employee ID, name and joining date. Explain the boundary condition.
SELECT * from phase1_employees;
SELECT employee_id, name, joining_date 
from phase1_employees 
where joining_date >= "2026-1-1";

-- Q13 · Basic — Retrieve IT employees earning more than £30,000.
SELECT name, department, salary 
FROM phase1_employees 
where department = "IT" and salary > 30000;

-- Q14 · Basic — Retrieve employees working in either HR or Finance using OR.
SELECT name, department 
from phase1_employees 
where department = "HR" 
or department = "Finance";

-- Q15 · Intermediate — Retrieve employees who do not work in IT using NOT. Explain what happens to employees whose department is NULL.
SELECT name, department 
from phase1_employees 
where NOT (department ="IT"); 
-- Noah is left out because his department is NULL, so the comparison is unknown.
-- Liam is included because his department is an empty string, which is a known value.

-- Q16 · Intermediate — Retrieve employees working in IT or HR who earn at least £45,000. Use parentheses to control precedence.
SELECT name, department, salary 
from phase1_employees 
where (department = "IT" or department = "HR") 
and salary>=45000;

-- Q17 · Advanced — Retrieve Finance employees earning at least £40,000, or Sales employees earning at least £50,000.
SELECT name, department, salary 
from phase1_employees 
WHERE (department="Finance" and salary >=40000) 
or (department = "sales" and salary >= 50000);
 -- Q18 · Debugging — A query uses WHERE department = 'IT' OR department = 'HR' AND salary >= 45000. Explain its actual behaviour and correct it so the salary condition applies to both departments.
SELECT name, department, salary 
from phase1_employees 
where (department = 'IT' OR department = 'HR') 
AND salary >= 45000; -- AND takes precedence over OR. Parentheses ensure the salary condition applies to both departments.

-- Module 04 — Advanced Filtering
-- Q19 · Basic — Retrieve employees belonging to IT, HR or Finance using IN.
select name, department 
from phase1_employees 
where department IN ("IT" , "HR" , "Finance");

-- Q20 · Basic — Retrieve employees not belonging to IT or HR using NOT IN. Explain how NULL departments are treated.
SELECT name, department 
from phase1_employees 
where department not IN ('IT', 'HR'); 
-- Employees whose department is NULL are excluded because the comparison returns unknown, and WHERE keeps only rows where the condition is true.

-- Q21 · Basic — Retrieve employees earning between £30,000 and £50,000 inclusive using BETWEEN.
select name, department, salary 
FROM phase1_employees 
where salary 
BETWEEN 30000 and 50000;

-- Q22 · Intermediate — Retrieve employees whose known salaries are outside the £30,000–£50,000 range using NOT BETWEEN.
select name, department, salary 
FROM phase1_employees 
where salary 
NOT BETWEEN 30000 and 50000;

-- Q23 · Basic — Retrieve employees whose names start with S.
SELECT * 
from phase1_employees 
where name like 'S%';

-- Q24 · Intermediate — Retrieve employees whose names end with a and whose salary is at least £40,000.
SELECT name, salary 
FROM phase1_employees
where name like '%a' 
and salary >=40000;

-- Q25 · Intermediate — Retrieve employees whose names contain exactly five characters and whose salary is below £50,000.
SELECT name, salary 
from phase1_employees
WHERE name like '_____' and salary < 50000;

-- Advanced — Retrieve employees from IT or Finance who joined during 2026, earn between £35,000 and £60,000 inclusive, and whose names contain the letter a.
select * 
FROM phase1_employees 
WHERE department IN ('IT', 'Finance')
and name like '%a%'
and joining_date >= '2026-1-1'
and joining_date < '2027-1-1'
and salary between 35000 and 60000;

/* More:
Basic
1. Show the name and joining date of employees who joined after 1 March 2026.*/
SELECT name, joining_date
from phase1_employees 
WHERE joining_date >'2026-3-1';
/*
2. Show employees who joined on or after 1 January 2026 and work in IT.
*/
SELECT * 
from phase1_employees
WHERE department ='IT' and joining_date >= '2026-1-1';
/*
3. Show employees whose salary is between £30,000 and £50,000, including both amounts.*/
SELECT name, salary 
from phase1_employees
where salary BETWEEN 30000 and 50000;
/*
Intermediate
4. Show employees who work in HR or Finance and joined before 1 April 2026.*/
SELECT name, department, joining_date
from phase1_employees
where department IN ('HR','Finance') and joining_date < '2026-4-1';

/*
5. Show employees who joined between 1 March 2026 and 31 July 2026, including both dates.*/
SELECT name, joining_date 
from phase1_employees
where joining_date >='2026-3-1'
and joining_date <'2026-8-1';

/*
6. Show IT employees whose salary is between £35,000 and £50,000, including both amounts, and who joined during 2026.*/
SELECT * 
FROM phase1_employees
where department ='IT'
and salary BETWEEN 35000 and 50000
and joining_date >='2026-1-1'
and joining_date< '2027-1-1';
/*7. Show employees who work in Sales or joined before 1 January 2026.*/
SELECT name, department
FROM phase1_employees
where department = 'sales'
or joining_date <'2026-1-1';
-- Challenge
/*8. Show employees who work in IT or HR, earn at least £45,000 and joined during 2026. Use parentheses.*/
SELECT name, department, joining_date
FROM phase1_employees
where department IN ('IT','HR') 
and salary >=45000
and joining_date >='2026-1-1'
and joining_date<'2027-1-1';

/*9. Show employees who meet either of these conditions:
   - Work in Finance and earn at least £40,000.
   - Work in Sales and joined on or after 1 October 2026.*/
SELECT name, department, salary, joining_date
from phase1_employees
WHERE (department = 'finance' and salary >= 40000)
or (department = 'sales' and joining_date >= '2026-10-1');

/*10. The following query is intended to show IT and HR employees earning at least £45,000. Explain what it actually does and correct it.*/
SELECT * 
FROM phase1_employees
where department IN ('IT','HR') and salary >=45000;
