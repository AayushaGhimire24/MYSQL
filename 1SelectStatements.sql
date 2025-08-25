SELECT *
FROM employee_demographics;

SELECT first_name, last_name, birth_date
-- -to add plus ten year in age
 age ,
 age+ 10
FROM employee_demographics;

SELECT DISTINCT gender
FROM employee_demographics;