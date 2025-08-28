create database depart;
use depart;
create table departments(
      department_id int primary key,
      department_name varchar(100)
);

create table employees (
     emp_id int primary key,
     emp_name varchar(100) not null,
     hire_date date,
     department_id int,
     foreign key ( department_id) references departments(department_id)
);

create table salaries (
       salary_id int primary key ,
       emp_id int,
       amount decimal (10,2),
       effective_date date,
       foreign key (emp_id) references employees(emp_id)
);

insert into departments (department_id,department_name ) values
(1, 'human resources'),
(2, 'engineering'),
(3, 'finance'),
(4, 'marketing');

-- Insert sample data into employees

INSERT INTO employees (emp_id, emp_name, hire_date, department_id) VALUES
(101, 'Alice Johnson', '2021-06-15', 1),
(102, 'Bob Smith', '2020-03-22', 2),
(103, 'Charlie Lee', '2019-11-10', 2),
(104, 'Diana Prince', '2022-01-05', 3),
(105, 'Ethan Hunt', '2018-08-30', 4),
(106, 'Fiona Brown', '2023-02-12', NULL); 

-- No department

-- Insert sample data into salaries

INSERT INTO salaries (salary_id, emp_id, amount, effective_date) VALUES
(201, 101, 4500.00, '2022-01-01'),
(202, 101, 4800.00, '2023-01-01'),
(203, 102, 6000.00, '2021-06-01'),
(204, 102, 6200.00, '2022-06-01'),
(205, 103, 5800.00, '2020-10-01'),
(206, 104, 7000.00, '2022-02-01'),
(207, 105, 5200.00, '2019-03-01'),
(208, 105, 5300.00, '2020-03-01'),
(209, 106, 4000.00, '2023-02-15');

select * from departments;
select * from employees;
select * from salaries;

select a.emp_name, b.department_name
from employees as a
inner join departments as b
on a.department_id = b.department_id;

select a.salary_id ,b.emp_name,a.amount
from salaries as a
inner join employees as b
on a.emp_id=b.emp_id;

select e.emp_name, d.department_name , s.amount
from employees as e
inner join departments as d 
on e.department_id =d.department_id
inner join salaries as s
on s.emp_id = e.emp_id;

-- list the employees without department

select a.emp_name
from employees as a
left outer join departments  as d
on a.department_id= d.department_id
where d.department_id is null;

-- find all departments with their assigned employees

select d.department_name ,e.emp_name
from departments as d
left join employees as e
on d.department_id=e.department_id;

-- list all salary records,even if the employees is not found

select e.amount,a.emp_id
from salaries as e
left join employees as a
on a.emp_id=e.emp_id
where e.emp_id is null;

--show total departments and number of employee in each

select a.department_name,count(e.emp_name)
from departments as a
inner join employees as e
on a.department_id=e.department_id
group by a.department_name;

--find the highest salary per department

select d.department_name,sum(s.amount) as total_dep
from salaries as s
left join employees as a
on a.emp_id=s.emp_id
left join departments as d
on d.department_id=a.department_id
group by d.department_name
order by total_dep desc;

-- list department with average salary of employees

select e.emp_name, s.amount
from employees as e 
join salaries as s
on e.emp_id =s.emp_id
where e.hire_date > '2022-01-01';

-- find the total salary paid in each department

select d.department_name, sum(s.amount) as total_salary
from departments as d
join employees as e
on d.department_id = e.department_id
join salaries as s
on s.emp_id= e.emp_id
group by d.department_name 
order by sum(s.amount) desc;

-- list the employees name and salary on any specific date

select e.emp_name , s.amount
from employees as e
join salaries as s
on e.emp_id = s.emp_id
where s.effective_date = '2022-01-01';

-- find the employee and the number of salary updates they had

select e.emp_name,count(s.amount)
from employees as e
join salaries as s
on e.emp_id=s.emp_id
group by e.emp_name 
order by count(s.amount);

-- show employees whose last salary updates was before 2023

select e.emp_name , max(s.effective_date)
from employees as e
join salaries as s
on e.emp_id=s.emp_id
group by e.emp_name
having max(s.effective_date) < '2023-01-01'
order by max(s.effective_date) desc;

-- list department that have no employee assigned

select e.emp_name , count(d.department_name)
from departments as d
join employees as e
on d.department_id=e.department_id
group by e.emp_name
having count(d.department_name) is null;

SELECT e.department_id, d.department_name,e.emp_name
FROM employees e
LEFT JOIN departments d
ON d.department_id = e.department_id
WHERE e.department_id IS NULL;

-- list department where total salary exceeds 50,000

select d.department_name , sum(s.amount)
from departments as d
join employees as e
on d.department_id=e.department_id
join salaries as s
on e.emp_id=s.emp_id
group by d.department_name
having sum(s.amount) > 10000;

-- find the employee without any salaries entires in 2024

select e.emp_name,sum(s.amount),s.effective_date
from employees as e
join salaries as s
on e.emp_id=s.emp_id
group by e.emp_name,s.effective_date
having s.effective_date < '2024-01-01'
order by sum(s.amount);

-- department with most employee

select d.department_name,count(e.emp_id)
from departments d
join employees e
on d.department_id=e.department_id
group by d.department_name
order by count(e.emp_id) desc;

-- duplicate salary entries per employee
 
-- employees with gaps

select e.emp_name,
       s1.amount as '1st record of salary',
       s2.amount as '2nd record of salary'
from employees as e
join salaries as s1 on e.emp_id = s1.emp_id
join salaries as s2 on e.emp_id=s2.emp_id
and (s1.salary_id != s2.salary_id)
where DATEDIFF(DAY,s1.effective_date,s2.effective_date) > 365;

-- list the employee who earns the same salary as another employee

SELECT s1.amount,e.emp_name
from employees as e
join salaries as s1
on e.emp_id=s1.emp_id
where s1.amount in (
select s2.amount
from salaries as s2
group by s2.amount
having count (distinct s2.emp_id)> 1
);