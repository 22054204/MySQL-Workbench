-- Topic 15 → INNER JOIN (does -> Only matching rows from both tables)


-- Show employee name and department name
select t1.emp_name, t2.dept_name from employees as t1
Inner Join departments as t2
ON t1.department_id = t2.dept_id;

-- Show employee name, department name, and city
select t1.emp_name, t2.dept_name, t1.city from employees as t1
Inner Join departments as t2
ON t1.department_id = t2.dept_id;

-- Show employees working in IT department
select t1.emp_name, t2.dept_name from employees as t1
Inner Join departments as t2
ON t1.department_id = t2.dept_id
where t2.dept_name = "IT";

-- Show employee name and department location
select t1.emp_name, t2.location from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id;

-- Show employees whose department location is Bangalore
select t1.emp_name, t2.location from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id
where t2.location = "Bangalore";

-- Show total employees in each department name
select t2.dept_name, count(*) as total_employees from employees as t1
inner join departments  as t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show average salary for each department name
select t2.dept_name, avg(salary) from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show highest salary in each department name
select t2.dept_name, max(salary) as highest_salary from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show employee name, designation, and department name
select t1.emp_name, t1.designation, t2.dept_name from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id;

-- Show departments having more than 3 employees
select t2.dept_name, count(*) from employees as t1
inner join departments as t2
on t1.department_id = t2.dept_id
group by t2.dept_name
having count(*)>3;