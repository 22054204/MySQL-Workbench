-- Topic 3 → WHERE

-- Show all employees whose salary is greater than 70000
select * from employees 
where salary>70000;

-- Show employees whose city is Delhi.
select * from employees
where city = 'Delhi';

-- Show employees whose age is less than 25.
select * from employees
where age<25;

-- Show employees whose department_id is 2.
select * from employees
where department_id = 2;

-- Show employees who joined after 2022-01-01.
select * from employees
where joining_date > '2022-01-01';