CREATE DATABASE class_student;
USE class_student;
 
CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    academic_year INT NOT NULL
);
 
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    class_id VARCHAR(10) NOT NULL,
    FOREIGN KEY (class_id) REFERENCES Class (class_id)
);
 
INSERT INTO Class (class_id, class_name, academic_year) VALUES
    ('LOP001', 'Kỹ thuật phần mềm K47', 2024),
    ('LOP002', 'Khoa học máy tính K47', 2024),
    ('LOP003', 'Hệ thống thông tin K47', 2024);
 
INSERT INTO Student (student_id, full_name, birth_date, class_id) VALUES
    ('SV001', 'Nguyễn Văn An', '2005-03-15', 'LOP001'),
    ('SV002', 'Trần Thị Bình', '2005-07-22', 'LOP001'),
    ('SV003', 'Lê Minh Châu', '2004-11-08', 'LOP002'),
    ('SV004', 'Phạm Thu Dung', '2005-01-30', 'LOP002'),
    ('SV005', 'Hoàng Văn Em', '2004-09-14', 'LOP003');
 