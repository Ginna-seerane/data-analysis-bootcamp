-- Window functions

SELECT a.first_name,a.last_name,AVG(salary) OVER(partition by gender)
FROM employee_demographics a
JOIN employee_salary b
	ON a.employee_id= b.employee_id;

SELECT a.employee_id,a.first_name,a.last_name,SUM(salary) OVER(partition by gender ORDER BY b.employee_id)
FROM employee_demographics a
JOIN employee_salary b
	ON a.employee_id= b.employee_id;
    
SELECT a.employee_id,a.first_name,a.last_name,salary,row_number() over(PARTITION BY gender  ORDER BY salary DESC) AS row_Num,
RANK() over(PARTITION BY gender  ORDER BY salary DESC) as rank_num
,DENSE_RANK() over(PARTITION BY gender  ORDER BY salary DESC) as dense_rank_num
FROM employee_demographics a
JOIN employee_salary b
	ON a.employee_id= b.employee_id;
    
