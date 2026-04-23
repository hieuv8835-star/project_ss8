create database miniproject;
use miniproject;
create table department(
dept_id int primary key auto_increment,
dept_name varchar(100) not null,
location varchar(100)
);

create table employee(
emp_id int primary key auto_increment,
emp_name varchar(100) not null,
gender int default 1,
birth_date date,
salary decimal(12,2),
dept_id int,
foreign key (dept_id) references department (dept_id)
);

create table project(
project_id int primary key auto_increment,
project_name varchar(150) not null,
emp_id int,
foreign key (emp_id) references employee (emp_id),
start_date date default (current_date),
end_date date

);

insert into department (dept_id, dept_name, location)
values
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

insert into employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email)
values
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

insert into project (project_id, project_name, emp_id, start_date, end_date)
values
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', null);

alter table employee
add email varchar(100) unique;

alter table project
modify project_name varchar(200);

alter table project
add constraint chk_date
check (end_date >= start_date);

update employee
set salary = salary + 200
where dept_id = 1;

update project
set end_date = '2024-12-31'
where end_date is null;

delete from project
where start_date < '20264-02-01';

select 
emp_name,
email,
case 
    when gender = 1 then 'Nam'
    when gender = 0 then 'Nu'
end as gender_name
from employee;

select 
upper(emp_name) as emp_name_upper,
timestampdiff(year, birth_date, curdate()) as age
from employee;

select 
e.emp_name,
e.salary,
d.dept_name
from employee e
inner join department d on e.dept_id = d.dept_id;

select *
from employee
order by salary desc
limit 2;

select 
dept_id,
count(*) as total_employee
from employee
group by dept_id
having count(*) >= 2;

select *
from employee
where salary > (
    select avg(salary) from employee
);

select *
from employee
where emp_id in (
    select distinct emp_id from project
);

select *
from employee e1
where salary = (
    select max(salary)
    from employee e2
    where e1.dept_id = e2.dept_id
);


