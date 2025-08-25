-- String functions
SELECT LENGTH('skyfall');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 1; -- 1 is ascending, 2 is descending

SELECT UPPER('sky');
SELECT LOWER('SKY');

SELECT first_name, UPPER(first_name)
FROM employee_demographics;

-- TRIM
SELECT TRIM('            SKY');

-- Substring
SELECT first_name,last_name,
LEFT(first_name, 4),
RIGHT(last_name,4),
SUBSTRING(first_name, 3, 2), 
birth_date, 
SUBSTRING(birth_date, 6,2) AS birth_month
FROM employee_demographics;


-- REPLACE -> will replace specific characters with a different character that you want
SELECT first_name, REPLACE(first_name, 'A','Z')
FROM employee_demographics;

-- LOCATE
SELECT  first_name, LOCATE('An',first_name)
FROM employee_demographics;

-- CONTATINATION
SELECT first_name, last_name,
CONCAT(first_name,' ',last_name)
FROM employee_demographics;
