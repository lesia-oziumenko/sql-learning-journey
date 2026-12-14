
/*
Lesson 01: Introduction to SQL
Date: 2026-12-09
Author: LOZ

Topics:
- SELECT
- FROM
- Column aliases
- Table aliases
*/

-- Task 1: Select all columns from the departments table

SELECT *
FROM employees.departments;

SELECT *
FROM departments;


-- Task 2: Select employees' first names, last names and hire dates

SELECT
    first_name,
    last_name,
    hire_date
FROM employees.employees;


-- Task 3: Select all columns and rename selected columns using aliases

SELECT
    emp_no,
    first_name AS name,
    last_name AS surname,
    birth_date,
    gender,
    hire_date
FROM employees.employees;


-- Task 4: Select columns using a table alias

SELECT
    dep.dept_no,
    dep.dept_name
FROM employees.departments AS dep;
