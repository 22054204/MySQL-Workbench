-- Topic 17 → SELF JOIN (done -> A table joins with ITSELF)


-- Show employee name and manager name
select t1.emp_name, t2.emp_name as manager from employees t1
join employees t2
on t1.manager_id = t2.emp_id;

-- Show employees who do not have managers
select t1.emp_name from employees t1
left join employees t2
on t1.manager_id = t2.emp_id
where t2.emp_id is null;

-- Show employees and managers working in same city
select t1.emp_name, t2.emp_name as manager
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t1.city = t2.city;

-- Show employees and managers working in different cities
select t1.emp_name, t2.emp_name as manager
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t1.city <> t2.city;

-- Show employees whose manager belongs to HR department
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
join departments t3
on t2.department_id = t3.dept_id
where t3.dept_name = 'HR';

-- Show employees whose manager has more experience_years
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t2.experience_years > t1.experience_years;

-- Show managers having more than 2 employees under them
select t2.emp_name as manager, count(*) as total_employees
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
group by t2.emp_name
having count(*) > 2;

-- Show employee, manager, employee salary, manager salary
select
t1.emp_name,
t2.emp_name as manager,
t1.salary as employee_salary,
t2.salary as manager_salary
from employees t1
join employees t2
on t1.manager_id = t2.emp_id;

-- Show employees whose manager joined earlier than them
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t2.joining_date < t1.joining_date;

-- Show employees whose manager bonus is greater than 10000
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t2.bonus > 10000;

-- Show managers who manage employees from different cities
select distinct t2.emp_name as manager
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t1.city <> t2.city;

-- Show employees whose manager is NULL
select emp_name
from employees
where manager_id is null;

-- Show top manager with highest team size
select
t2.emp_name as manager,
count(*) as team_size
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
group by t2.emp_name
order by team_size desc
limit 1;

-- Show employees earning more than their managers
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
where t1.salary > t2.salary;