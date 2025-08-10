#HAVING VS WHERE CLAUSE

SELECT gender,AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age);

Select occupation,AVG(salary)
From employee_salary
where occupation LIKE '%manager'
GROUP BY occupation
having avg(salary) > 75000;

