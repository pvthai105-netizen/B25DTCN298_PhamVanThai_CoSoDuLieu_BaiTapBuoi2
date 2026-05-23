CREATE DATABASE enrollment;
USE enrollment;
 
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);
 
CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(150) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);
 
CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES Student (student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject (subject_id)
);
 
INSERT INTO Student (student_id, full_name) VALUES
    ('SV001', 'Nguyễn Văn An'),
    ('SV002', 'Trần Thị Bình'),
    ('SV003', 'Lê Minh Châu');
 
INSERT INTO Subject (subject_id, subject_name, credits) VALUES
    ('MH001', 'Lập trình hướng đối tượng', 3),
    ('MH002', 'Cơ sở dữ liệu', 3),
    ('MH003', 'Mạng máy tính', 2);
 
INSERT INTO Enrollment (student_id, subject_id, enrollment_date) VALUES
    ('SV001', 'MH001', '2024-09-01'),
    ('SV001', 'MH002', '2024-09-01'),
    ('SV002', 'MH001', '2024-09-02'),
    ('SV002', 'MH003', '2024-09-02'),
    ('SV003', 'MH002', '2024-09-03');