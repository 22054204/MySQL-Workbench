-- Topic 13 → GROUP BY

-- Find total employees in each city
select city, count(*) as total_emp from employees
group by city;

-- Find average salary in each department_id
select department_id, avg(salary) from employees
group by department_id;

-- Find highest salary in each department_id
select department_id, max(salary) from employees
group by department_id;

-- Find total bonus in each city
select city, sum(bonus) from employees
group by city;

-- Find average age for each gender
select gender, avg(age) from employees
group by gender;

-- Find total salary for each designation
select designation, sum(salary) from employees
group by designation;

-- Find total employees in each department_id
select department_id, count(*) from employees
group by department_id;

-- Find minimum salary in each city
select city, min(salary) from employees
group by city;

-- Find maximum experience_years in each department_id
select department_id, max(experience_years) from employees
group by department_id;

-- Find total employees grouped by joining year
select year(joining_date) as joining_year, count(*) from employees
group by joining_year;