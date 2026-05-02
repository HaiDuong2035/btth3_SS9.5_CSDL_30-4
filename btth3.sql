create database btth3;
use btth3;
create table teachers (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    salary decimal(10, 2) not null check(salary >= 0)
);
create table courses (
	id int primary key auto_increment,
    course_name varchar(100) not null unique,
    teacher_id int,
    foreign key (teacher_id) references teachers(id),
    credits text not null,
    tuition_fee decimal(10, 2) not null check(tuition_fee >= 0) 
);
create table students (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender enum('nam', 'nữ')
);
create table enrollments (
	id int primary key auto_increment,
    student_id int,
    foreign key (student_id) references students(id),
    course_id int,
    foreign key (course_id) references courses(id),
    enrollment_date date not null default(current_date()),
    score decimal(2, 1) check(score between 0 and 10 or score is null)
);
insert teachers(full_name, salary) values
('Nguyễn Thanh A', 7000000),
('Vũ Ngọc B', 6500000),
('Trần Thị C', 7500000);
insert courses(course_name, teacher_id, credits, tuition_fee) values
('IT', 1, 'IT', 1500000),
('Lập trình C++', 1, 'C++', 2000000),
('Lập trình C', 2, 'C', 1500000),
('Lập trình web', 2, 'HTML, CSS, JS', 1000000),
('Cơ sở dữ liệu', null, 'SQL', 2000000),
('Tiếng anh', 3, 'English', 1500000);
insert students (full_name, date_of_birth, gender) values
('Nguyễn Văn A', '2003-01-10', 'nam'),
('Trần Thị B', '2002-05-22', 'nữ'),
('Lê Văn C', '2005-07-15', 'nam'),
('Phạm Thị D', '2001-03-18', 'nữ'),
('Hoàng Văn E', '2002-12-01', 'nam'),
('Đỗ Thị F', '2005-09-09', 'nữ'),
('Nguyễn Văn G', '2001-11-11', 'nam'),
('Trần Thị H', '2002-06-30', 'nữ'),
('Lê Văn I', '2003-08-25', 'nam'),
('Phạm Thị K', '2005-02-14', 'nữ');
insert enrollments (student_id, course_id, enrollment_date, score) values
(1, 1, '2026-03-01', 8.5),
(1, 2, '2026-03-02', 5.0),
(2, 1, '2026-03-01', 9.0),
(2, 3, '2026-03-03', 6.5),
(3, 6, '2026-03-02', 5.0),
(3, 4, '2026-03-04', null),
(4, 1, '2026-03-01', 7.5),
(5, 5, '2026-03-05', 8.0),
(6, 6, '2026-03-03', 6.0),
(7, 2, '2026-03-02', 4.5),
(8, 4, '2026-03-04', 9.5),
(9, 5, '2026-03-05', 7.0),
(10, 6, '2026-03-01', 8.0),
(4, 3, '2026-03-03', null),
(6, 2, '2026-03-02', 4.5);
update teachers
set salary = salary * 1.1
where id in (
	select distinct teacher_id
    from courses
    where course_name = 'IT'
);
select full_name, count(course_name)
from teachers t
inner join courses c on c.teacher_id = t.id
group by c.teacher_id;
select course_name, sum(tuition_fee)
from courses c
inner join enrollments e on e.course_id = c.id
group by c.id;
select full_name, count(course_id)
from enrollments e
inner join students s on e.student_id = s.id
group by s.id;
select course_name, avg(score)
from enrollments e
inner join courses c on c.id = e.course_id
group by c.id
having avg(score) < 5;