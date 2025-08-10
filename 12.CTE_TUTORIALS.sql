-- CTEs Common Table Expression

WITH CTE_Example AS
(
SELECT gender,avg(salary) av,max(salary) max_sal,min(salary) min_sal,count(salary) count_sal
FROM employee_demographics a
JOIN employee_salary b
	ON a.employee_id=b.employee_id
    GROUP BY gender
)
SELECT AVG(av)
FROM CTE_Example;

WITH CTE_AVARAGE_salary AS
(
	SELECT CONCAT(first_name,'  ', last_name) AS Full_name,AVG(salary) as Avarage_Salary
    FROM employee_salary
    Group by Full_name
)  SELECT Full_name,Avarage_Salary
   FROM CTE_AVARAGE_salary;
   
WITH CTE_Example AS
(
SELECT gender,avg(b.salary) av,max(b.salary) max_sal,min(b.salary) min_sal,count(b.salary) count_sal
FROM employee_demographics a
WHERE birth_date>'1995-01-01'
),
CTE_Example2 AS
(
	SELECT employee_id,salary
    FROM employee_salary b
    WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.emplyee_id=CTE_Example2.employee_id;