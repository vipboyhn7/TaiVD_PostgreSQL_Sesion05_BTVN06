CREATE DATABASE session05;

CREATE SCHEMA btvn06;

set search_path to btvn06;

CREATE TABLE departments
(
    dept_id   SERIAL PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE employees
(
    emp_id    SERIAL PRIMARY KEY,
    emp_name  VARCHAR(100),
    dept_id   INT REFERENCES departments (dept_id),
    salary    NUMERIC(10, 2),
    hire_date DATE
);

CREATE TABLE projects
(
    project_id   SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    dept_id      INT REFERENCES departments (dept_id)
);


INSERT INTO departments (dept_name)
VALUES ('Phòng IT'),
       ('Phòng Nhân sự'),
       ('Phòng Kế toán'),
       ('Phòng Marketing'),
       ('Phòng Kinh doanh'),
       ('Phòng Nghiên cứu & Phát triển'),
       ('Phòng Vận hành'),
       ('Phòng Pháp chế'),
       ('Phòng Chăm sóc khách hàng'),
       ('Phòng Hậu cần');


INSERT INTO employees (emp_name, dept_id, salary, hire_date)
VALUES ('Nguyễn Văn Hưng', 1, 25000000.00, '2023-01-15'),
       ('Trần Thị Lan', 2, 15000000.00, '2022-05-20'),
       ('Lê Quốc Bảo', 1, 28000000.00, '2021-11-10'),
       ('Phạm Minh Khang', 3, 18000000.00, '2024-02-01'),
       ('Hoàng Thị Thanh', 4, 16000000.00, '2023-07-12'),
       ('Vũ Quang Sáng', 5, 20000000.00, '2020-09-05'),
       ('Đặng Hữu Phước', 6, 30000000.00, '2021-03-25'),
       ('Bùi Bích Ngọc', 7, 14000000.00, '2022-08-18'),
       ('Ngô Thanh Tùng', 8, 22000000.00, '2023-10-30'),
       ('Lý Hải Yến', 9, 13000000.00, '2024-01-05');


INSERT INTO projects (project_name, dept_id)
VALUES ('Dự án Chuyển đổi số toàn diện', 1),
       ('Chiến dịch Tuyển dụng Mùa hè 2026', 2),
       ('Kiểm toán Nội bộ Quý 1', 3),
       ('Chiến dịch Quảng cáo Ra mắt Sản phẩm', 4),
       ('Mở rộng Thị trường miền Nam', 5),
       ('Phát triển Ứng dụng AI', 6),
       ('Tối ưu hóa Quy trình Kho bãi', 7),
       ('Cập nhật Hợp đồng Tiêu chuẩn', 8),
       ('Khảo sát Mức độ Hài lòng Khách hàng', 9),
       ('Nâng cấp Hệ thống Vận tải', 10);

--1. ALIAS:
--a. Hiển thị danh sách nhân viên gồm: Tên nhân viên, Phòng ban, Lương
--b. dùng bí danh bảng ngắn (employees as e, departments as d).
select e.emp_name  as "Tên nhân viên",
       d.dept_name as "Tên phòng ban",
       e.salary    as "Lương"
from departments d
         join employees e on d.dept_id = e.dept_id
order by e.emp_name;

--2. Aggregate Functions:
--a. Tính:
--i. Tổng quỹ lương toàn công ty
--ii. Mức lương trung bình
--iii. Lương cao nhất, thấp nhất
--iv. Số nhân viên
select sum(e.salary) as "Tổng lương công ty",
       avg(e.salary) as "Lương trung bình",
       min(e.salary) as "Lương thấp nhất",
       max(e.salary) as "Lương cao nhất"
from departments d
         join employees e on d.dept_id = e.dept_id;

--3. GROUP BY / HAVING:
--a. Tính mức lương trung bình của từng phòng ban
--b. chỉ hiển thị những phòng ban có lương trung bình > 15.000.000
select d.dept_name   as "Tên phòng ban",
       avg(e.salary) as "Lương trung bình theo phòng ban"
from departments d
         join employees e on d.dept_id = e.dept_id
group by dept_name
having avg(e.salary) > 15000000;

--4. JOIN:
--a. Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
select p.project_name as "Tên dự án",
       d.dept_name    as "Tên phòng ban",
       e.emp_name     as "Tên nhân viên"
from departments d
         join employees e on d.dept_id = e.dept_id
         join projects p on d.dept_id = p.dept_id
order by project_name, dept_name;

--5. Subquery:
--a. Tìm nhân viên có lương cao nhất trong mỗi phòng ban
--b. Gợi ý: Subquery lồng trong WHERE salary IN (SELECT MAX(...))
select e.emp_name,
       d.dept_name,
       e.salary
from employees e
         join departments d on e.dept_id = d.dept_id
where (e.dept_id, e.salary) in (select dept_id, MAX(salary)
                                from employees
                                group by dept_id);