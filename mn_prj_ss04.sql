create database cntt03_ss04;
use cntt03_ss04;

create table instructor (
    instructor_id int auto_increment primary key,
    full_name varchar(100),
    email varchar(150)
);

create table student (
    student_id int auto_increment primary key,
    full_name varchar(100),
    birth_date date,
    email varchar(150)
);

create table course (
    course_id int auto_increment primary key,
    course_name varchar(200),
    description text,
    total_sessions int,
    instructor_id int,
    foreign key (instructor_id) references instructor(instructor_id)
);

create table enrollment (
    enrollment_id int auto_increment primary key,
    student_id int,
    course_id int,
    enrollment_date date,
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

create table result (
    result_id int auto_increment primary key,
    student_id int,
    course_id int,
    midterm_score decimal(4,2),
    final_score decimal(4,2),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into instructor (full_name, email) values
('Nguyễn Văn An', 'nguyen.van.an@university.edu.vn'),
('Trần Thị Bích', 'tran.thi.bich@university.edu.vn'),
('Lê Hoàng Cường', 'le.hoang.cuong@university.edu.vn'),
('Phạm Thị Dung', 'pham.thi.dung@university.edu.vn'),
('Hoàng Văn Em', 'hoang.van.em@university.edu.vn');

insert into student (full_name, birth_date, email) values
('Vũ Thị Lan', '2002-03-15', 'vu.thi.lan@student.edu.vn'),
('Đỗ Minh Tuấn', '2001-07-22', 'do.minh.tuan@student.edu.vn'),
('Ngô Thị Mai', '2003-01-10', 'ngo.thi.mai@student.edu.vn'),
('Bùi Quốc Hùng', '2002-11-05', 'bui.quoc.hung@student.edu.vn'),
('Lý Thị Hoa', '2001-09-30', 'ly.thi.hoa@student.edu.vn'),
('Trịnh Văn Khoa', '2003-06-18', 'trinh.van.khoa@student.edu.vn');

insert into course (course_name, description, total_sessions, instructor_id) values
('Lập trình Python cơ bản', 'Học Python cơ bản.', 20, 1),
('Cơ sở dữ liệu SQL', 'Thiết kế CSDL quan hệ.', 24, 2),
('Lập trình Web Frontend', 'HTML5, CSS3, JavaScript.', 30, 3),
('Machine Learning nhập môn', 'Các thuật toán học máy.', 18, 4),
('Mạng máy tính', 'Kiến trúc TCP/IP.', 16, 5),
('Cấu trúc dữ liệu và Giải thuật', 'Các thuật toán cơ bản.', 22, 1);

insert into enrollment (student_id, course_id, enrollment_date) values
(1, 1, '2025-01-10'),
(1, 2, '2025-01-10'),
(2, 2, '2025-01-11'),
(2, 3, '2025-01-11'),
(3, 1, '2025-01-12'),
(3, 4, '2025-01-12'),
(4, 5, '2025-01-13'),
(5, 4, '2025-01-14'),
(5, 6, '2025-01-14'),
(6, 2, '2025-01-15'),
(6, 5, '2025-01-15');

insert into result (student_id, course_id, midterm_score, final_score) values
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 2, 8.5, 9.0),
(2, 3, 7.0, 7.5),
(3, 1, 9.0, 8.5),
(3, 4, 6.5, 7.0),
(4, 5, 8.0, 8.5),
(5, 4, 7.5, 8.0),
(5, 6, 9.0, 9.5),
(6, 2, 7.0, 7.5),
(6, 5, 6.5, 7.0);

update student set email = 'tuan.do.new@student.edu.vn' where student_id = 2;
update course set description = 'Học ML thực hành với Python.' where course_id = 4;
update result set final_score = 7.5 where student_id = 4 and course_id = 3;

delete from result where student_id = 4 and course_id = 3;
delete from enrollment where student_id = 4 and course_id = 3;

select * from student;
select * from instructor;
select * from course;
select * from enrollment;
select * from result;