-- Topic 2: DISTINCT

-- Show all unique cities from employees.
select Distinct city from employees;

-- Show all unique department IDs.
select distinct department_id from employees;

-- Show unique combinations of: city and department_id and (Combination means repeated pairs should appear only once.)
select Distinct city, department_id from employees;