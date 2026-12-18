/* Lesson_ AgrWHERE vs HAVING_COUNT_SUM_AVG_MIN_MAX_GROUP BY
2026-12-16
 by LOZ */
 
 -- Вивести кількість співробітниківalter
 
 SELECT COUNT(emp_no) AS CounntEmp
 FROM employees.employees;
 
 -- Вивести максимальну і мінімальну дату найму співробітників
 SELECT MAX(hire_date) AS MaxHireDate,
	MIN(hire_date) AS MinHireDate
 FROM employees.employees;
 
 -- Виведемо суму ЗП за 2020 рік
 SELECT SUM(salary) AS SumSalary
 FROM employees.salaries
 WHERE from_date BETWEEN '2020-01-01' AND '2020-12-31';
 
 -- Виведемо середню, максимальну та мінімальну ЗП
SELECT AVG(salary) AS AvgSal,
	MAX(salary) AS MaxSal,
    MIN(salary) AS MinSal
    FROM employees.salaries;
    
    -- Вивести середню ЗП по кожному працівнику
    
    SELECT emp_no,
		AVG(salary) AS AvgSal
    FROM employees.salaries
    GROUP BY emp_no;
    
    
    -- Вивезти кількість співробітників кожної посади
    SELECT title,
		COUNT(emp_no) AS CoutnEmp
    FROM employees.titles
    GROUP BY title;
    
    -- Вивести кількість історичних менеджерів кожного департамкнту
    
    SELECT dept_no,
    COUNT(emp_no) AS CountMng
    FROM employees.dept_mng
    GROUP BY dept_no;
    
    -- Вивести кількість співробітників чоловіків і жінокalter
    
    SELECT gender,
		COUNT(emp_no) AS CountEmp
    FROM employees.employees
    GROUP BY gender;
    
    -- Вивести усіх працівників, чия середня ЗП перевищує 120 000
    
    SELECT emp_no,
		AVG(salary) AS AvgSal
	FROM employees.salaries
    GROUP BY emp_no
    HAVING AVG(salary) > 120000;
    
    
    
    
