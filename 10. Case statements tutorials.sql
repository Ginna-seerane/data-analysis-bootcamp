-- Case Statements

SELECT first_name,
last_name,age,
CASE
	WHEN age<=30 THEN 'Young'
    WHEN age BETWEEN 31 and 50 THEN 'Old'
    WHEN age >=50 THEN 'Elderly'
END AS Age_Bracket
FROM employee_demographics;

-- pAY increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% Bonus

SELECT first_name,last_name,salary,
CASE
	WHEN salary < 50000 THEN salary + (salary*0.05)
    WHEN salary > 50000 THEN salary + (salary*0.07) 
END New_Salary,
CASE
	WHEN dept_id=6 THEN salary * .10
    END AS Bonus
FROM employee_salary;

SELECT *
FROM employee_salary;

SELECT *
FROM parks_departments;

