SELECT *
FROM employee_salary
WHERE first_name="Leslie";

SELECT *
FROM employee_salary
WHERE salary<=50000;

-- using AND Operator
SELECT *
FROM employee_demographics
WHERE birth_date>'1985-01-01' AND gender="Female";

-- LIKE Statement
SELECT *
FROM employee_demographics
-- where first_name LIKE "Jer%"; -- starts with Jer and any character behind that
-- where first_name LIKE "%Jer%" -- name that have jer in between 
WHERE first_name LIKE "a__" OR birth_Date LIKE '1989%'
; -- starts with a and has 2 character or birthdate in 1989 and something after that

