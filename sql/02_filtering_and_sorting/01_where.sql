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
