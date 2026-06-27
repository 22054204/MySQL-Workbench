-- Topic 16 → LEFT JOIN (does -> All rows from left table + matching rows from right table || intersection)


-- For learning LEFT JOIN properly, first insert this extra employee
INSERT INTO employees
VALUES
(121, 'Ghost', 'Male', 26, NULL, 'Tester', 50000, 2000, 2, 'Jaipur', '2024-01-01', NULL);

-- Show all employees and their department names using LEFT JOIN
select t1.emp_name, t2.dept_name from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id;

-- Show employee name, department name, and city
select t1.emp_name, t2.dept_name, t1.city from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id;

-- Show employees working in IT department
select t1.emp_name from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
where t2.dept_name = "IT";

-- Show employee name and department location
select t1.emp_name, t2.location from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id;

-- Show employees whose department location is Bangalore
select emp_name from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
where location = "Bangalore";

-- Show total employees in each department name
select dept_name, count(*) from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
group by dept_name;

-- Show average salary for each department name
select dept_name, avg(salary) from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
group by dept_name;

-- Show highest salary in each department name
select dept_name, max(salary) from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
group by dept_name;

-- Show employee name, designation, and department name
select t1.emp_name, t1.designation, t2.dept_name from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id;

-- Show departments having more than 3 employees
select t2.dept_name, count(*) from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
group by t2.dept_name
having count(*)>3;

-- Show employees whose department does NOT exist
select emp_name from employees as t1
left join departments as t2
on t1.department_id = t2.dept_id
where t2.dept_id is null;
-- select * from employees
-- select * from departments
-- Show departments that currently have no employees
select t1.dept_name from departments as t1
left join employees as t2
on t2.department_id = t1.dept_id
where t2.emp_id is NULL;