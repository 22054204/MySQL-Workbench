CREATE DATABASE practice;
USE practice;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    department_id INT,
    designation VARCHAR(50),
    salary INT,
    bonus INT,
    experience_years INT,
    city VARCHAR(50),
    joining_date DATE,
    manager_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(dept_id)
);

INSERT INTO departments VALUES
(1, 'HR', 'Delhi'),
(2, 'IT', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Marketing', 'Chennai'),
(5, 'Operations', 'Hyderabad');

INSERT INTO employees VALUES
(101, 'Ranjan', 'Male', 21, 2, 'Software Engineer', 55000, 5000, 1, 'Bhubaneswar', '2023-01-10', 109),
(102, 'Priya', 'Female', 24, 1, 'HR Executive', 45000, 3000, 2, 'Delhi', '2022-05-14', 112),
(103, 'Aman', 'Male', 28, 2, 'Backend Developer', 70000, 8000, 5, 'Mumbai', '2021-03-22', 109),
(104, 'Sneha', 'Female', 26, 3, 'Accountant', 65000, 7000, 4, 'Kolkata', '2020-07-19', 115),
(105, 'Rahul', 'Male', 30, 4, 'Marketing Lead', 80000, 10000, 7, 'Chennai', '2019-11-01', 118),
(106, 'Anjali', 'Female', 23, 1, 'Recruiter', 48000, 3500, 2, 'Hyderabad', '2022-09-18', 112),
(107, 'Vikash', 'Male', 27, 2, 'Frontend Developer', 72000, 9000, 5, 'Pune', '2021-12-11', 109),
(108, 'Neha', 'Female', 25, 3, 'Financial Analyst', 54000, 4000, 3, 'Delhi', '2023-04-05', 115),
(109, 'Arjun', 'Male', 29, 2, 'Tech Lead', 120000, 20000, 9, 'Mumbai', '2018-06-25', NULL),
(110, 'Kiran', 'Female', 22, 4, 'SEO Analyst', 40000, 2500, 1, 'Bhubaneswar', '2024-01-15', 105),
(111, 'Rohit', 'Male', 31, 5, 'Operations Manager', 95000, 12000, 8, 'Bangalore', '2017-08-17', NULL),
(112, 'Pooja', 'Female', 35, 1, 'HR Manager', 98000, 15000, 10, 'Delhi', '2015-02-20', NULL),
(113, 'Nikhil', 'Male', 26, 4, 'Content Strategist', 58000, 5000, 3, 'Pune', '2022-10-09', 105),
(114, 'Simran', 'Female', 24, 5, 'Operations Executive', 47000, 3000, 2, 'Chandigarh', '2023-11-12', 111),
(115, 'Yash', 'Male', 33, 3, 'Finance Manager', 105000, 18000, 11, 'Hyderabad', '2014-04-18', NULL),
(116, 'Tina', 'Female', 29, 2, 'Data Engineer', 88000, 10000, 6, 'Bangalore', '2020-09-28', 109),
(117, 'Soham', 'Male', 27, 2, 'QA Engineer', 62000, 6000, 4, 'Kolkata', '2021-05-06', 109),
(118, 'Meera', 'Female', 32, 4, 'Marketing Manager', 102000, 17000, 9, 'Chennai', '2016-03-11', NULL),
(119, 'Aditya', 'Male', 23, 5, 'Support Engineer', 43000, 2000, 1, 'Mumbai', '2024-02-01', 111),
(120, 'Kavya', 'Female', 28, 3, 'Senior Accountant', 76000, 9000, 5, 'Delhi', '2019-12-15', 115);