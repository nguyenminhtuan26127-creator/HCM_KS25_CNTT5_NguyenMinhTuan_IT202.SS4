create database elearning_management_db;
use elearning_management_db;

create table students(
    student_id int primary key auto_increment,
    student_fullname varchar(255) not null, 
    student_day_of_birth date not null,
    student_email varchar(255) not null unique
);

create table teachers(
    teacher_id int primary key auto_increment,
    teacher_fullname varchar(255) not null,
    teacher_email varchar(255) not null unique
);


create table courses(
    course_id int primary key auto_increment,
    course_name varchar(300) not null,
    course_decription text,
    teacher_id int not null,
    foreign key (teacher_id) references teachers(teacher_id)
    on delete cascade
);


create table enrollments(
    enrollment_id int primary key auto_increment,
    create_at date not null,
    student_id int not null,
    course_id int not null,
    unique (student_id, course_id),
    foreign key (student_id) references students(student_id) on delete cascade,
    foreign key (course_id) references courses(course_id) on delete cascade
);

create table results(
    result_id int primary key auto_increment,
    student_id int not null,
    course_id int not null,
    midterm_score float check( midterm_score >= 0 and midterm_score <= 10),
    final_score float check( final_score >= 0 and final_score <= 10),
    unique(student_id, course_id),
    foreign key (student_id) references enrollments(student_id) on delete cascade,
    foreign key (course_id) references enrollments(course_id) on delete cascade
);

insert into students(student_fullname, student_day_of_birth, student_email) values
('Nguyen Van An', '2005-03-12', 'an.nguyen@gmail.com'),
('Tran Thi Binh', '2006-07-25', 'binh.tran@gmail.com'),
('Le Hoang Minh', '2005-11-02', 'minh.le@gmail.com'),
('Pham Gia Huy', '2006-01-18', 'huy.pham@gmail.com'),
('Do Thi Lan', '2005-09-30', 'lan.do@gmail.com');

insert into teachers(teacher_fullname, teacher_email) values
('Nguyen Van Tuan', 'tuan.nguyen@gmail.com'),
('Tran Thi Hoa', 'hoa.tran@gmail.com'),
('Le Minh Duc', 'duc.le@gmail.com'),
('Pham Quang Hieu', 'hieu.pham@gmail.com'),
('Vo Thi Mai', 'mai.vo@gmail.com');

insert into courses(course_name, course_decription, teacher_id) values
('Web Development', 'Học cách xây dựng website với HTML, CSS, JavaScript và các kỹ thuật phát triển web hiện đại', 1),
('Database Fundamentals', 'Giới thiệu về cơ sở dữ liệu, SQL và cách thiết kế hệ thống dữ liệu hiệu quả', 2),
('Java Programming', 'Học lập trình Java cơ bản, tư duy hướng đối tượng (OOP) và xây dựng ứng dụng', 3),
('English Communication', 'Phát triển kỹ năng giao tiếp tiếng Anh trong các tình huống thực tế', 4),
('Data Structures', 'Tìm hiểu các cấu trúc dữ liệu phổ biến và cách áp dụng trong giải thuật', 5);

INSERT INTO enrollments (create_at, student_id, course_id) VALUES
('2026-04-01', 1, 1),
('2026-04-01', 2, 2),
('2026-04-01', 3, 3),
('2026-04-01', 4, 4),
('2026-04-01', 5, 5);

INSERT INTO results (student_id, course_id, midterm_score, final_score) VALUES
(1, 1, 7.5, 8.0),
(2, 2, 6.0, 7.0),
(3, 3, 8.5, 9.0),
(4, 4, 5.5, 6.5),
(5, 5, 9.0, 9.5); 

update students
set student_email = 'example@gmail.com'
where student_id = 1;

update courses 
set course_decription = 'instance about IT ....'
where course_id = 1;

update results
set final_score = NULL
where result_id = 5;
courses
-- Xóa khóa học
Delete From enrollments
Where student_id = 1 AND course_id = 1;

-- Xóa Kết quả học tập
Delete From results
Where student_id = 1 AND course_id = 1;

select student_fullname, student_day_of_birth,student_email from students limit 100;
select teacher_fullname,teacher_email from teachers limit 100;
select course_name,course_decription from courses limit 100;
select * from enrollments limit 100;
select * from results limit 100;
