 /* Lesson 03 ORDER BY/LIMIT/OFFSET
 2026-12-16
 by LOZ */
 
 
 -- Вивести список імен та прізвищ співробітників відсортувавши його за іменем
 
 SELECT *
 FROM employees.employees
 ORDER BY first_name ASC;
 
 -- Вивести список імен та прізвищ співробітників відсортувавши його за іменем та прізвищем за спаданням
 
 SELECT *
 FROM employees.employees
 ORDER BY first_name DESC,
	last_name DESC;
    
    -- Вивеси список співробітників за датою найму
    
    SELECT *
    FROM employees.employees
    ORDER BY hire_date ASC;
    
    -- Вивести 50 першиз найтятих співробітників
    SELECT *
    FROM employees.employees
    ORDER BY hire_date ASC
    LIMIT 50;
    
    
    -- Вивести зміни останніх 20 посад
    SELECT *
    FROM employees.titles
    ORDER BY from_date DESC
    LIMIT 20;
    
    
    -- Вивести список 9 менеджерів за датою продовження
    
    SELECT *
    FROM employees.dept_mng
    ORDER BY to_date DESC
    LIMIT 9;
    
    -- Вивести 200 найнятих співробітників
    
    SELECT *
    FROM employees.employees
    ORDER BY hire_date ASC
    LIMIT 100
    OFFSET 100;
    
    
    -- Виведемо за номер співробтника 10 співробітників пропкстивши 10.
    
    
    SELECT *
    FROM employees.employees
    LIMIT 10
    OFFSET 10;
    
    
    -- Взяти співробітників найнятих у 2023 році та впорядкувати за пізвищем
    
    SELECT *
    FROM employees.employees
    WHERE hire_date BETWEEN '2023-01-001' AND '2023-12-31'
    ORDER BY last_name;
    
