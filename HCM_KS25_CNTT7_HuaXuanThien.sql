create database Company_DB;
use Company_DB;

create table Department(
dept_id int PRIMARY KEY AUTO_INCREMENT,
dept_name varchar (100) not null,
location varchar(100)
);

-- select * from Department;

create table Employee (
emp_id int primary key auto_increment,
emp_name varchar(100) not null,
gender INT default 1,
birth_date date,
salary decimal(12,2),
dept_id INT,
foreign key (dept_id) references Department(dept_id) on update cascade
);
-- select * from Employee;

create table Project (
project_id int primary key auto_increment,
project_name varchar(150) not null,
emp_id int,
foreign key (emp_id) references Employee(emp_id),
start_date date default (current_date),
end_date date
);

-- select * from Project;
-- câu 2
alter table Employee
add email varchar(100) unique;

alter table Project
modify project_name varchar(200) not null;

alter table Project
add constraint check_date
CHECK (end_date >= start_date);

-- câu 3

insert into Department (dept_name, location)  values 
('IT','Ha Noi'),
('HR','HCM'),
('Marketing','Da Nang');

insert into Employee (emp_name, gender, birth_date, salary, dept_id, email) values
('Nguyen Van A',1,'1990-01-15',1500,1,'a@gmail.com'),
('Tran Thi B',0,'1995-05-20',1200,1,'b@gmail.com'),
('Le Minh C',1,'1988-10-10',2000,2,'c@gmail.com'),
('Pham Thi D',0,'1992-12-05',1800,3,'d@gmail.com');

insert into Project (project_id, project_name, emp_id, start_date, end_date)
values
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', null);

update Employee
set salary = salary + 200
where dept_id = 1;

update Project
set end_date = '2024-12-31'
where end_date is null;