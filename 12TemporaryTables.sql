-- temporary tables -> Only visible to the session that they are created in (used for storing intermediate results for complex queries)
CREATE TEMPORARY TABLE temp_table
(first_name varchar(50),
last_name varchar(50),
favourite_movie varchar(100)
);
INSERT INTO temp_table
VALUES('Aayusha', 'Ghimire', 'Hangover');
SELECT *
FROM temp_table;


-- real world problem (selecting data from already existing table)
CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary>= 50000;

SELECT *
FROM salary_over_50k;

