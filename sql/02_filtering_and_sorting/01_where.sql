/*
Lesson 02: Filtering Data with WHERE
Date: 2026-12-14
Author: LOZ

Topics:
- WHERE
*/

-- вивезти співробітників найнятих у 2023 році
SELECT *
FROM employees.employees
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-01';
-- Вивести співробітників найтятих у 2023 році
SELECT *
FROM employees.employees
WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';

-- список співробітників ім'я яких на літеру А

SELECT *
FROM employees.employees
WHERE first_name LIKE ("A%");

-- Вивести співробітників ім'я яких починається на літеру А та складається тільки з 4 символів

SELECT *
FROM employees.employees
WHERE first_name LIKE ("A___");

-- Перквірити чи є пусті значення в колонці ласт неймalter

SELECT *
FROM employees.employees
WHERE last_name IS NULL;

-- Вивести список департаментів окрім d005, d006, d007

SELECT *
FROM employees.departments
WHERE dept_no NOT IN ("d005", "d006", "d007");

-- Вивести список співробітниць з іменем Utz

SELECT *
FROM employees.employees
WHERE gender = "F" AND first_name LIKE ("Utz");

-- Вивезти список співробітниць з іменем Utz або співробітників чоловічої статі з іменем Florina

SELECT * 
FROM employees.employees
WHERE gender = "F" AND first_name = "Utz"
	OR gender = "M" AND first_name = "Florina";
    
    SELECT * 
FROM employees.employees
WHERE (gender = "F" AND first_name = "Utz")
	OR (gender = "M" AND first_name = "Florina");
    
    -- Вивезти список співробітниць з іменем Utz або співробітників чоловічої статі з іменем Florina

SELECT *
FROM employees.employees
WHERE gender = "F" AND (first_name = "Utz" OR first_name = "Florina");
