-- Topic 18 → RIGHT JOIN (does -> All rows from right table + matching rows from left table || intersection)

-- Show all departments with employee names
select t2.dept_name, t1.emp_name
from employees t1
right join departments t2
on t1.department_id = t2.dept_id;

-- Show all department locations even if no employees exist
select t2.location, t1.emp_name
from employees t1
right join departments t2
on t1.department_id = t2.dept_id;

-- Show departments having zero employees
select t2.dept_name
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
where t1.emp_id is null;

-- Show all department names and total employees
select t2.dept_name, count(t1.emp_id) as total_employees
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show department names and average salary including empty departments
select t2.dept_name, avg(t1.salary) as average_salary
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show departments where no employee exists
select t2.dept_name
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
where t1.emp_id is null;

-- Show all department names and maximum salary
select t2.dept_name, max(t1.salary)
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show department names and total bonus
select t2.dept_name, sum(t1.bonus)
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name;

-- Show departments where total employees are less than 2
select t2.dept_name, count(t1.emp_id)
from employees t1
right join departments t2
on t1.department_id = t2.dept_id
group by t2.dept_name
having count(t1.emp_id) < 2;

-- Show all department names even if no matching employee exists
select t2.dept_name, t1.emp_name
from employees t1
right join departments t2
on t1.department_id = t2.dept_id;