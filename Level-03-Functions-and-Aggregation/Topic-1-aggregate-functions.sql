-- Topic 12 → Aggregate Functions {COUNT(), SUM(), AVG(), MIN(), MAX()}

-- Find total number of employees
select COUNT(*) from employees;

-- Find total salary of all employees
select SUM(salary) from employees;

-- Find average salary of employees
select avg(salary) from employees;

-- Find highest salary
-- Method 1
select MAX(salary) from employees;
-- Method 2
select salary from employees
order by salary desc
limit 1 offset 0;

-- Find lowest salary
-- Method 1
select MIN(salary) from employees;
-- Method 2
select salary from employees
order by salary
limit 1 offset 0;

-- Find average bonus
select avg(bonus) from employees;

-- Find total bonus of all employees
select sum(bonus) from employees;

-- Find highest experience_years
select max(experience_years) from employees;

-- Find lowest age
select min(age) from employees;

-- Find number of employees whose city is Delhi
select count(*) from employees
where city = 'Delhi';