-- string functions

SELECT length('skyfall');

SELECT first_name,length(first_name)
FROM employee_demographics
order by 2;

select upper('sky');
select lower('sky');

select TRIM('   sky     ');
select LTRIM('   sky     ');
select RTRIM('   sky     ');

SELECT first_name,
LEFT(first_name,4),
RIGHT(first_name,4),
SUBSTRING(first_name,3,2),
SUBSTRING(birth_date,6,2)
FROM employee_demographics;

SELECT first_name,REPLACE(first_name,'a','z')
FROM employee_demographics;

SELECT LOCATE('x','Alex');

Select first_name,LOCATE('Ann',first_name)
from employee_demographics;

SELECT first_name,' ',last_name,
concat(first_name,' ',last_name) AS full_name
FROM employee_demographics;





