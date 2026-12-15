create database university_management_system;

use university_management_system;

create table students (
    studentid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    birthdate date,
    enrollmentdate date
);

insert into students (studentid, firstname, lastname, email, birthdate, enrollmentdate)
values
(1, 'rahul', 'sharma', 'rahul.sharma@gmail.com', '2002-04-15', '2022-08-01'),
(2, 'priya', 'patel', 'priya.patel@gmail.com', '2003-06-21', '2023-07-15'),
(3, 'amit', 'verma', 'amit.verma@gmail.com', '2001-11-10', '2021-08-10'),
(4, 'neha', 'desai', 'neha.desai@gmail.com', '2002-02-25', '2022-09-05'),
(5, 'arjun', 'mehta', 'arjun.mehta@gmail.com', '2003-09-12', '2023-08-01'),
(6, 'sneha', 'shah', 'sneha.shah@gmail.com', '2001-07-18', '2021-07-20'),
(7, 'rohan', 'joshi', 'rohan.joshi@gmail.com', '2002-12-05', '2022-08-15'),
(8, 'isha', 'thakur', 'isha.thakur@gmail.com', '2003-03-30', '2023-07-10'),
(9, 'karan', 'singh', 'karan.singh@gmail.com', '2001-05-22', '2021-09-01'),
(10, 'meera', 'nair', 'meera.nair@gmail.com', '2002-10-08', '2022-07-25');

select * from students;

create table courses (
    courseid int primary key,
    coursename varchar(100),
    departmentid int,
    credits int
);

insert into courses (courseid, coursename, departmentid, credits)
values
(101, 'introduction to programming', 1, 4),
(102, 'data structures', 1, 4),
(103, 'database management systems', 1, 3),
(104, 'computer networks', 1, 3),
(105, 'calculus', 2, 4),
(106, 'linear algebra', 2, 3),
(107, 'business management', 3, 3),
(108, 'financial accounting', 3, 4),
(109, 'physics fundamentals', 4, 3),
(110, 'english communication', 5, 2);

select * from courses;

create table instructors (
    instructorid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    departmentid int
);

insert into instructors (instructorid, firstname, lastname, email, departmentid)
values
(1, 'sanjay', 'sharma', 'sanjay.sharma@university.edu', 1),
(2, 'anjali', 'patel', 'anjali.patel@university.edu', 2),
(3, 'vikram', 'desai', 'vikram.desai@university.edu', 1),
(4, 'kavita', 'mehta', 'kavita.mehta@university.edu', 3),
(5, 'rajesh', 'shah', 'rajesh.shah@university.edu', 2),
(6, 'pooja', 'joshi', 'pooja.joshi@university.edu', 4),
(7, 'amit', 'verma', 'amit.verma@university.edu', 1),
(8, 'richa', 'nair', 'richa.nair@university.edu', 5),
(9, 'manish', 'singh', 'manish.singh@university.edu', 3),
(10, 'deepa', 'rao', 'deepa.rao@university.edu', 4);

create table enrollments (
    enrollmentid int primary key,
    studentid int,
    courseid int,
    enrollmentdate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);

insert into enrollments (enrollmentid, studentid, courseid, enrollmentdate)
values
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2023-07-15'),
(3, 3, 103, '2021-08-10'),
(4, 4, 104, '2023-09-05'),
(5, 5, 105, '2024-08-01'),
(6, 6, 106, '2021-07-20'),
(7, 7, 107, '2022-08-15'),
(8, 8, 108, '2024-07-10'),
(9, 9, 109, '2023-09-01'),
(10, 10, 110, '2024-07-25');

select * from enrollments;

create table departments (
    departmentid int primary key,
    departmentname varchar(100)
);

insert into departments (departmentid, departmentname)
values
(1, 'computer science'),
(2, 'mathematics'),
(3, 'business administration'),
(4, 'physics'),
(5, 'english literature');

select * from departments;

update courses
set coursename = 'introduction to sql'
where courseid = 101;

insert into students
(studentid, firstname, lastname, email, birthdate, enrollmentdate)
values
(11, 'kunal', 'malhotra', 'kunal.malhotra@gmail.com', '2002-08-14', '2024-08-01'),
(12, 'aisha', 'khan', 'aisha.khan@gmail.com', '2003-01-19', '2024-08-01'),
(13, 'varun', 'gupta', 'varun.gupta@gmail.com', '2002-06-11', '2023-08-01'),
(14, 'riya', 'kapoor', 'riya.kapoor@gmail.com', '2003-04-23', '2024-08-01'),
(15, 'nishant', 'jain', 'nishant.jain@gmail.com', '2001-12-09', '2022-08-01');


-- enroll students in data structures

insert into enrollments
(enrollmentid, studentid, courseid, enrollmentdate)
values
(11, 1, 102, '2022-08-01'),
(12, 3, 102, '2022-08-10'),
(13, 4, 102, '2023-09-05'),
(14, 5, 102, '2024-08-01'),
(15, 6, 102, '2021-07-20'),
(16, 7, 102, '2022-08-15'),
(17, 8, 102, '2024-07-10'),
(18, 9, 102, '2023-09-01'),
(19, 10, 102, '2024-07-25'),
(20, 11, 102, '2024-08-01'),
(21, 12, 102, '2024-08-01'),
(22, 13, 102, '2023-08-01'),
(23, 14, 102, '2024-08-01'),
(24, 15, 102, '2022-08-01'),
(25, 2, 101, '2023-07-15'),
(26, 3, 101, '2021-08-10'),
(27, 4, 101, '2023-09-05'),
(28, 5, 101, '2024-08-01'),
(29, 6, 101, '2021-07-20');

insert into students values
(99, 'test', 'student', 'test.student@gmail.com', '2002-01-01', '2024-08-01');

select * from students where studentid = 99;

update students
set firstname = 'updated'
where studentid = 99;

delete from students where studentid = 99;

insert into courses values
(999, 'test course', 1, 3);

select * from courses where courseid = 999;

update courses
set coursename = 'updated course'
where courseid = 999;

delete from courses where courseid = 999;

insert into instructors values
(99, 'test', 'instructor', 'test@university.edu', 1);

select * from instructors where instructorid = 99;

update instructors
set firstname = 'updated'
where instructorid = 99;

delete from instructors where instructorid = 99;

insert into enrollments values
(99, 1, 101, '2024-08-01');

select * from enrollments where enrollmentid = 99;

update enrollments
set courseid = 102
where enrollmentid = 99;

delete from enrollments where enrollmentid = 99;

insert into departments values
(99, 'test department');

select * from departments where departmentid = 99;

update departments
set departmentname = 'updated department'
where departmentid = 99;

delete from departments where departmentid = 99;

select *
from students
where enrollmentdate >= '2023-01-01';

select c.courseid, c.coursename, d.departmentname, c.credits
from courses c
inner join departments d
on c.departmentid = d.departmentid
where d.departmentname = 'mathematics'
limit 5;

select c.coursename, count(e.studentid) as total_students
from courses c
inner join enrollments e
on c.courseid = e.courseid
group by c.courseid, c.coursename
having count(e.studentid) > 5;

select s.studentid, s.firstname, s.lastname
from students s
inner join enrollments e
on s.studentid = e.studentid
inner join courses c
on e.courseid = c.courseid
where c.coursename in ('introduction to sql', 'data structures')
group by s.studentid, s.firstname, s.lastname
having count(distinct c.courseid) = 2;

select distinct s.studentid, s.firstname, s.lastname
from students s
inner join enrollments e
on s.studentid = e.studentid
inner join courses c
on e.courseid = c.courseid
where c.coursename in ('introduction to sql', 'data structures');

select avg(credits) as average_credits
from courses;

alter table instructors
add salary decimal(10,2);

set sql_safe_updates = 0;

update instructors
set salary = case
    when instructorid = 1 then 65000
    when instructorid = 2 then 58000
    when instructorid = 3 then 72000
    when instructorid = 4 then 60000
    when instructorid = 5 then 55000
    when instructorid = 6 then 62000
    when instructorid = 7 then 75000
    when instructorid = 8 then 57000
    when instructorid = 9 then 68000
    when instructorid = 10 then 61000
end;

select max(i.salary) as maximum_salary
from instructors i
inner join departments d
on i.departmentid = d.departmentid
where d.departmentname = 'computer science';

select d.departmentname,
count(distinct e.studentid) as total_students
from departments d
inner join courses c
on d.departmentid = c.departmentid
inner join enrollments e
on c.courseid = e.courseid
group by d.departmentid, d.departmentname;

select s.studentid, s.firstname, s.lastname,
c.courseid, c.coursename
from students s
inner join enrollments e
on s.studentid = e.studentid
inner join courses c
on e.courseid = c.courseid;

select s.studentid, s.firstname, s.lastname,
c.courseid, c.coursename
from students s
left join enrollments e
on s.studentid = e.studentid
left join courses c
on e.courseid = c.courseid;

select studentid, firstname, lastname
from students
where studentid in (
    select studentid
    from enrollments
    where courseid in (
        select courseid
        from enrollments
        group by courseid
        having count(studentid) > 10
    )
);

select studentid, firstname, lastname,
year(enrollmentdate) as enrollment_year
from students;

select instructorid,
concat(firstname, ' ', lastname) as instructor_name
from instructors;

select enrollmentid, courseid, studentid,
count(studentid) over (
    order by enrollmentid
) as running_total
from enrollments;

select studentid, firstname, lastname, enrollmentdate,
case
    when enrollmentdate < date_sub(curdate(), interval 4 year)
    then 'senior'
    else 'junior'
end as student_status
from students;