-- Topic 6 → ORDER BY

-- Show all employees sorted by salary in ascending order.
select * from employees
order by salary; -- default value is Aesc

-- how all employees sorted by salary in descending order.
select * from employees
order by salary Desc;

-- Show employees sorted by age from youngest to oldest.
select * from employees
order by age;

-- Show employees sorted alphabetically by employee name.
select * from employees
order by emp_name;

-- Show employees sorted by: department_id ascending , salary descending
select * from employees
order by department_id, salary Desc;