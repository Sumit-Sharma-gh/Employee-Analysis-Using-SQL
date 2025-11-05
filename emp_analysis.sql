create database emp;

-- Display all records from the employee table.
select * from emp.emp;

-- Show only first_name, last_name, and salary of all employees.
select first_name , last_name , salary from emp.emp;

-- List employees who work in the IT department.
select first_name , job_title
from emp.emp
where job_title = 'IT Manager';

-- Find employees located in Mumbai.
select first_name , location
from emp.emp
where location = 'Mumbai';

-- Display all employees with a salary greater than ₹60,000.
select * from emp.emp
where salary > 60000;

-- Show employees hired after 2018-01-01.
select * from emp.emp
where hire_date > '2018-01-01';

-- Find all employees whose name starts with ‘S’.
select * from emp.emp
where substr(first_name , 1,1 ) = 'S';

-- Display unique department names .
select distinct department_name
from emp.emp;

-- Show employees who are Female (F) and work in HR department.
select * from emp.emp
where gender = 'F' 
and department_name = 'HR';

-- List all employees who have a commission greater than ₹5,000.
select * from emp.emp
where commission > 5000;

                     --  🔹 Level 2 — Sorting & Filtering Logic

-- Display top 10 highest paid employees 
select * from emp.emp
order by salary
desc limit 10;

-- Show employees from Delhi or Bengaluru.
select * from emp.emp
where location in ('Delhi','Bengaluru');

-- Find employees not working in the ‘Sales’ department.
select * from emp.emp
where department_name != 'Sales';

-- Show all employees whose salary is between ₹30,000 and ₹80,000.
select * from emp.emp
where salary >= 30000 and salary <= 80000
order by salary 
desc;

-- Display employees where commission = 0 (no bonus).
select * from emp.emp
where commission = 0;

-- List all employees sorted by hire_date (newest first).
select * from emp.emp
order by hire_date
desc;

-- Show only employees with manager_id = E101.
select * from emp.emp
where manager_id = 'E101';

-- Find employees whose last name ends with ‘a’.
select * from emp.emp
where substr(last_name , -1, 1) = 'a';

				-- 🔹 Level 3 — Aggregation (GROUP BY, HAVING)
 
-- Find total number of employees in each department.
select count(*) as Total_Employee , department_name 
from emp.emp
group by department_name;

-- Find average salary per department.
select ROUND(avg(salary),2) as Average_Salary , department_name 
from emp.emp
group by department_name;

-- Find highest salary in each city.
select max(salary) As Highest_salary , location
from emp.emp
group by location;

-- Find minimum salary for each job title.
select min(salary) as Minimum_Salary , job_title 
from emp.emp
group by job_title;

-- Show only those departments where average salary > ₹70,000.
select department_name , ROUND(avg(salary),2) from emp.emp
group by department_name
having avg(salary) > 70000;

-- Count number of employees hired in each year
select count(*) as Total , hire_date 
from emp.emp
group by hire_date
order by count(*) desc;

-- Find total commission paid per department.
select sum(commission) as Total_Comm , department_name
from emp.emp
group by department_name;

              -- 🔹 Level 4 — Advanced Queries

-- Find employees who joined before 2015 and earn more than ₹80,000.
select * from emp.emp
where hire_date < '2015-01-01'
and salary > 80000; 

-- Display department name and total salary (use SUM) sorted by highest total
select department_name , sum(salary) as TOTAL_SAL 
from emp.emp
group by department_name
order by sum(salary)
desc;

-- Find employees whose manager_id is the same as someone from the same department.

SELECT e1.emp_id, e1.first_name, e1.last_name, e1.department_id, e1.manager_id
FROM emp e1
JOIN emp e2
  ON e1.manager_id = e2.manager_id
 AND e1.department_id = e2.department_id
 AND e1.emp_id <> e2.emp_id;

-- Find all employees who joined in the same year as employee ‘E050’.
select first_name , last_name , job_title ,Emp_ID, hire_date
from emp.emp
where extract(year from hire_date) = (
select extract(year from hire_date)
from emp.emp 
where Emp_ID = 'E050' );

-- Show all employees who have the same job_title as ‘Neha Yadav’.
select * from 
emp.emp
where job_title in (select job_title
from emp.emp
where first_name = 'Neha' and last_name = 'Yadav');

-- Find all employees in the same city and department combination (multi-group query).
select * from emp.emp
where (location , department_name) in (
select location , department_name
from emp.emp
group by location, department_name
having count(*) > 1);

-- Show number of employees in each location (branch).
select count(*) as Total_Emp, location
from emp.emp
group by location
;

-- Find employees whose salary is greater than the average salary of their department.
select first_name , last_name , job_title ,avg(salary), salary
from emp.emp
where salary > avg(salary(department_name))
group by job_title;

-- Find employees with the earliest and latest hire dates.  

select max(hire_date) as Latest_hireDate,
min(hire_date) as Earliest_HireDate from emp.emp;

select first_name, last_name, hire_date
from emp.emp
where hire_date in (
    (select min(hire_date) from emp.emp),
    (select max(hire_date) from emp.emp)
);

-- Display department with the highest total commission.
select department_name , sum(commission) from emp.emp
group by department_name
order by sum(commission)
desc;

