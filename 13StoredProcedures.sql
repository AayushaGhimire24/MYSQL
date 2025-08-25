-- stored procedure -> is a way to save your sql code so that you can reuse over and over again. 
CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >=50000;
CALL large_salaries();

-- delimiter is (;)
DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
SELECT *
FROM employee_salary
WHERE salary >=50000;
SELECT *
FROM employee_salary
WHERE salary >=10000;
END $$
DELIMITER ;

CALL large_salaries3();

-- TO CREATE NEW STORAGE PROCEDURE, RIGHT Click on storage procedures and click on "create stored procedures" .
-- To view stored procedures, click on stored procedures and then they appear and click on small lightning bolt icon.