-- Topic 14 → HAVING {WHERE → filters rows && HAVING → filters groups}

-- Show cities having more than 2 employees
select city, count(*) from employees
group by city
Having count(*)>2;

-- Show department_id whose average salary is greater than 70000
select department_id, avg(salary) from employees
group by department_id
having avg(salary)>70000;

-- Show cities whose total bonus is greater than 10000
select city, sum(bonus) from employees
group by city
having sum(bonus)>10000;

-- Show designation whose total salary is greater than 150000
select designation, sum(salary) from employees
group by designation
having sum(salary)>150000;

-- Show gender groups having average age greater than 25
select gender, avg(age) from employees
group by gender
having avg(age)>25;

-- Show department_id having maximum salary greater than 100000
select department_id, max(salary) from employees
group by department_id
having max(salary)>100000;

-- Show joining years having more than 2 employees
select year(joining_date) , count(*) from employees
group by year(joining_date)
having count(*)>2;

-- Show cities having minimum salary less than 50000
select city, min(salary) from employees
group by city
having min(salary)<50000;

-- Show department_id having total employees greater than 3
select department_id, count(*) as total_emp from employees
group by department_id
having total_emp>3;

-- Show designations having average bonus between 5000 and 12000
select designation, avg(bonus) from employees
group by designation
having avg(bonus) between 5000 and 12000;