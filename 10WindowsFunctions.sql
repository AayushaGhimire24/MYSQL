-- Window Functions-> Allows us to look at the partition or a group but they keep each unique row in the output
-- GROUP BY
SELECT gender, AVG(salary) AS Avg_salary
FROM employee_demographics AS Demo
JOIN employee_salary AS Sal
ON Demo.employee_id = Sal.employee_id
GROUP BY gender;


-- windows function
SELECT gender,Demo.first_name, Demo.last_name, salary,
 -- AVG(salary) OVER(PARTITION BY gender  ORDER BY Demo.employee_id) AS Rolling_Total --  rolling total is going to start at a specific value and add on values from subsequent rows based off of your partitions
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,-- row number gives the number based on the partitioning or ordering
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num ,-- duplicates aako bela it assigns the same number
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num -- it duplicates the number but after that i gives numerically data, not positionally as the rank
 FROM employee_demographics AS Demo
JOIN employee_salary AS Sal
ON Demo.employee_id = Sal.employee_id;
