-- Topic 4 → Comparison Operators

-- Show employees whose salary is exactly 55000.
select * from employees
where salary = 55000;

-- Show employees whose city is NOT Delhi.
select * from employees
where city != 'Delhi';

-- Show employees whose age is greater than or equal to 28.
select * from employees
where age>=28;

-- Show employees whose bonus is less than or equal to 5000.
select * from employees
where bonus<=5000;

-- Show employees whose department_id is not 1. 
select * from employees
where department_id!=1;