-- Topic 7 → LIMIT

-- Show first 5 employees.
select * from employees
limit 5 offset 0;

-- Show top 3 highest salary employees.
select * from employees
order by salary desc
limit 3 offset 0;

-- Show 2 youngest employees.
select * from employees
order by age
limit 2 offset 0;

-- Show first 4 employees from department_id = 2.
select * from employees
where department_id = 2
limit 4 offset 0;

-- Show top 1 employee with maximum bonus.
select * from employees
order by bonus desc
limit 1 offset 0;