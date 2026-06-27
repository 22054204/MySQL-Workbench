-- Topic 19 → MULTIPLE JOINS (done -> Join three or more tables together)

-- Show employee name, department name and department location
select
t1.emp_name,
t2.dept_name,
t2.location
from employees t1
join departments t2
on t1.department_id = t2.dept_id;

-- Show employee name, manager name and department name
select
t1.emp_name,
t3.emp_name as manager,
t2.dept_name
from employees t1
join departments t2
on t1.department_id = t2.dept_id
left join employees t3
on t1.manager_id = t3.emp_id;

-- Show employee name, manager name and department location
select
t1.emp_name,
t3.emp_name as manager,
t2.location
from employees t1
join departments t2
on t1.department_id = t2.dept_id
left join employees t3
on t1.manager_id = t3.emp_id;

-- Show employees whose manager belongs to Finance department
select t1.emp_name
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
join departments t3
on t2.department_id = t3.dept_id
where t3.dept_name = 'Finance';

-- Show employee, manager, department name and department location
select
t1.emp_name,
t3.emp_name as manager,
t2.dept_name,
t2.location
from employees t1
join departments t2
on t1.department_id = t2.dept_id
left join employees t3
on t1.manager_id = t3.emp_id;

-- Show total employees in each department location
select
t2.location,
count(t1.emp_id)
from employees t1
join departments t2
on t1.department_id = t2.dept_id
group by t2.location;

-- Show average salary in each department location
select
t2.location,
avg(t1.salary)
from employees t1
join departments t2
on t1.department_id = t2.dept_id
group by t2.location;

-- Show manager name and total employees managed
select
t2.emp_name as manager,
count(t1.emp_id)
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
group by t2.emp_name;

-- Show managers and average salary of their team
select
t2.emp_name as manager,
avg(t1.salary)
from employees t1
join employees t2
on t1.manager_id = t2.emp_id
group by t2.emp_name;

-- Show department having highest average salary
select
t2.dept_name,
avg(t1.salary) as avg_salary
from employees t1
join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name
order by avg_salary desc
limit 1;