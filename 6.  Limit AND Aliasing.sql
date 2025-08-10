-- Limit AND Aliasing

Select*
FROM employee_demographics
ORDER BY age DESC
Limit 2, 1;

Select gender,AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age>40;