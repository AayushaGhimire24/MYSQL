-- JOINS
SELECT *
FROM employee_demographics;
SELECT *
FROM employee_salary;
-- INNER JOIN 
SELECT *
FROM employee_demographics as demo
INNER JOIN employee_salary as sal
ON demo.employee_id=sal.employee_id;

-- OUTER JOIN
-- LEFT JOIN and right join
SELECT *
FROM employee_demographics as demo
-- LEFT JOIN employee_salary as sal
RIGHT JOIN employee_salary as sal
on demo.employee_id=sal.employee_id;

-- SELF JOIN
SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_santa,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary emp1
JOIN employee_salary emp2
ON emp1.employee_id+1=emp2.employee_id;


-- JOINING multiple tables together
SELECT *
FROM employee_demographics as demo
INNER JOIN employee_salary as sal
ON demo.employee_id=sal.employee_id
INNER JOIN parks_departments as pd
ON  sal.dept_id=pd.department_id
;
SELECT *
FROM parks_departments;
