-- Topic 8 → IN

-- Show employees whose city is: Delhi, Mumbai, Pune
-- Method 1
select * from employees
where city = 'Delhi'
or city = 'Mumbai'
or city = 'Pune';
-- Method 2 
select * from employees
where city in('Delhi', 'Mumbai', 'Pune');

-- Show employees whose department_id is: 1, 3, 5
select * from employees			
where department_id in(1,3,5);

-- Show employees whose age is: 21, 24, 29
select * from employees
where age in(21, 24, 29);

-- Show employees whose designation is: HR Executive, Tech Lead, Accountant
-- Method 1
select * from employees
where designation = 'HR Executive'
or designation = 'Tech Lead'
or designation = 'Accountant';
-- Method 2
select * from employees
where designation in('HR Executive', 'Tech Lead','Accountant'); 

-- Show employees whose emp_id is: 101, 105, 120
select * from employees
where emp_id in(101, 105, 120);


-- Topic 9 → BETWEEN (BETWEEN in SQL is always inclusive)

-- Show employees whose salary is between: 50000, 80000
-- Method 1
select * from employees
where salary >= 50000 AND salary <= 80000;
-- Method 2
select * from employees
where salary between 50000 AND 80000;

-- Show employees whose age is between: 24, 30
select * from employees
where age between 24 and 30;

-- Show employees who joined between: 2020-01-01, 2022-12-31
-- Method 1
select * from employees
where joining_date between '2020-01-01' and '2022-12-31';
-- Method 2
SELECT *FROM employees 
WHERE joining_date LIKE '2020%' 
OR joining_date LIKE '2021%'  
OR joining_date LIKE '2022%';
-- Method 3
SELECT * FROM employees
WHERE joining_date >= '2020-01-01'
AND joining_date <= '2022-12-31';
-- Method 4
SELECT * FROM employees
WHERE YEAR(joining_date) BETWEEN 2020 AND 2022;
-- Method 4
select * from employees
where year(joining_date) in(2020, 2021, 2022);

-- Show employees whose bonus is between: 3000, 10000
select * from employees
where bonus between 3000 and 10000;

-- Show employees whose experience_years is between: 2, 5
select * from employees
where experience_years between 2 and 5;


-- Topic 10 → LIKE

-- Show employees whose names start with: A
select * from employees
where emp_name Like 'A%';

-- Show employees whose city ends with: i
select * from employees
where city Like '%i';

-- Show employees whose designation contains: Manager
select * from employees
where designation Like '%Manager%';

-- Show employees whose names contain: an
select * from employees
where emp_name Like '%an%';

-- Show employees whose city starts with: B and ends with: e
-- Method 1
select * from employees
where city Like 'B%' and city Like '%e';
-- Method 2
select * from employees
where city Like 'B%e';