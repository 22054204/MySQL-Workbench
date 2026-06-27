-- Topic 5 → AND OR NOT

-- Show employees whose: salary > 70000 AND city = Mumbai
select * from employees
where salary>70000 AND city='Mumbai';

-- Show employees whose: city = Delhi OR city = Pune
select * from employees
where city='Delhi' OR city='Pune';

-- Show employees whose: department_id = 2 AND experience_years > 4
select * from employees
where department_id = 2 AND experience_years > 4;

-- Show employees whose salary > 90000 OR bonus > 15000
select * from employees
where salary>90000 OR bonus>15000;

-- Show employees whose city is NOT Bangalore.
select * from employees
where city!='Bangalore';