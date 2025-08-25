-- HAVING VS WHERE
SELECT occupation, AVG(salary)
FROM employee_salary
GROUP BY occupation
HAVING AVG(salary)>75000;

-- Limit + Aliasing
SELECT * 
FROM employee_demographics
ORDER BY age desc
LIMIT 2,1;

-- Aliasing
SELECT gender, AVG(age)  as avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;
