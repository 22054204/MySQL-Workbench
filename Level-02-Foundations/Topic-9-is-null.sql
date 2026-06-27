-- Topic 11 → IS NULL

-- Show employees whose manager_id is NULL
-- Method 1
select * from employees
where manager_id is null;
-- Method 2
SELECT * FROM employees
WHERE ISNULL(manager_id);

-- Show employees whose manager_id is NOT NULL
select * from employees
where manager_id is not null;

-- Show employees whose bonus is NULL
select * from employees
where bonus is null;

-- Show employees whose city is NOT NULL
select * from employees
where city is not null;

-- Show employees whose joining_date is NULL
select * from employees
where joining_date is null;