CREATE DATABASE student_subject;
USE student_subject;
 
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);
 
CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);
 
INSERT INTO Student (student_id, full_name) VALUES
    ('SV001', 'Nguyễn Văn An'),
    ('SV002', 'Trần Thị Bình'),
    ('SV003', 'Lê Minh Châu');
 
INSERT INTO Subject (subject_id, subject_name, credits) VALUES
    ('MH001', 'Lập trình hướng đối tượng', 3),
    ('MH002', 'Cơ sở dữ liệu', 3),
    ('MH003', 'Mạng máy tính', 2),
    ('MH004', 'Trí tuệ nhân tạo', 3);