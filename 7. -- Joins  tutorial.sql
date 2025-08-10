-- Joins 
#Inner join or join
SELECT *
From employee_demographics;

SELECT *
FROM employee_demographics a
INNER JOIN employee_salary b
	ON a.employee_id=b.employee_id;
    
-- Outer Joins

-- Right Joinn and Left Join
SELECT *
FROM employee_demographics a
RIGHT JOIN employee_salary b
	ON a.employee_id=b.employee_id;

SELECT *
FROM employee_demographics a
LEFT JOIN employee_salary b
	ON a.employee_id=b.employee_id;
    
-- Self join
SELECT *
FROM employee_salary a
JOIN employee_salary b
	ON a.employee_id + 1=b.employee_id;
    

    
