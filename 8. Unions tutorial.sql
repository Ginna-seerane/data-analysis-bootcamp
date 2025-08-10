-- unions
select first_name,last_name
from employee_demographics
UNION distinct
select first_name,last_name
from employee_salary;

select first_name,last_name
from employee_demographics
UNION ALL
select first_name,last_name
from employee_salary;

select first_name,last_name, 'old' AS Label
from employee_demographics
where age > 50 AND gender='Male'
UNION
select first_name,last_name, 'old' AS Label
from employee_demographics
where age > 50 AND gender='Female'
UNION
select first_name,last_name, 'Highly_paid_employee' AS Label
from employee_salary
where salary > 70000
order by first_name,last_name;
