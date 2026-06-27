-- TOPIC 1 → SELECT

-- show department table
select * from departments;

-- show employee table / Show all columns from employees
select * from employees;

-- Show only: employee name  and salary
select emp_name, salary from employees;

-- Show: employee name and city and joining date
select emp_name as name, city as city, joining_date as date from employees;