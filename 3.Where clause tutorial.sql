#Where clause used to filter rows.

Select *
from employee_salary
where first_name = 'Leslie';

Select *
from employee_salary
where salary > 50000;

Select *
from employee_salary
where salary >= 50000;

Select *
from employee_salary
where salary < 50000;

Select *
from employee_salary
where salary <= 50000;

Select *
from employee_demographics
where gender != 'female';

Select *
from employee_demographics
where birth_date >  '1985-01-01';

#AND OR NOT --Logical operators

Select *
from employee_demographics
where birth_date >  '1985-01-01'
AND gender = 'male';

Select *
from employee_demographics
where birth_date >  '1985-01-01'
OR gender = 'male';

#Like Statement

Select *
from employee_demographics
where first_name LIKE 'Jer%';

Select *
from employee_demographics
where first_name LIKE 'a___%';

Select *
from employee_demographics
where birth_date LIKE '1989%';



