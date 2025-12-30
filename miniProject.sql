CREATE DATABASE online_learning;
USE online_learning;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructor (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    instructor_id INT NOT NULL,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE DEFAULT (CURRENT_DATE),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(3,1) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(3,1) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
-- thêm 
INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyễn Văn A', '2003-05-10', 'a@gmail.com'),
('Trần Thị B', '2002-08-15', 'b@gmail.com'),
('Lê Văn C', '2003-01-20', 'c@gmail.com'),
('Phạm Thị D', '2001-12-01', 'd@gmail.com'),
('Hoàng Văn E', '2002-06-18', 'e@gmail.com');

INSERT INTO Instructor (full_name, email) VALUES
('Thầy Minh', 'minh@uni.edu'),
('Cô Lan', 'lan@uni.edu'),
('Thầy Hùng', 'hung@uni.edu'),
('Cô Hoa', 'hoa@uni.edu'),
('Thầy Nam', 'nam@uni.edu');

INSERT INTO Course (course_name, description, total_sessions, instructor_id) VALUES
('Cơ sở dữ liệu', 'Học SQL cơ bản', 30, 1),
('Lập trình Java', 'Java từ cơ bản', 45, 2),
('Lập trình Web', 'HTML CSS JS', 40, 3),
('Python', 'Python căn bản', 35, 4),
('Cấu trúc dữ liệu', 'DSA cơ bản', 50, 5);

INSERT INTO Enrollment (student_id, course_id) VALUES
(1,1),(1,2),
(2,1),(2,3),
(3,4),
(4,5),
(5,2);

INSERT INTO Result (student_id, course_id, mid_score, final_score) VALUES
(1,1,7.5,8.0),
(1,2,8.0,8.5),
(2,1,6.5,7.0),
(2,3,7.0,7.5),
(3,4,8.5,9.0);

-- cập nhập
UPDATE Student
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

-- xoá
DELETE FROM Enrollment
WHERE student_id = 5 AND course_id = 2;

DELETE FROM Result
WHERE student_id = 5 AND course_id = 2;

-- xem 
SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;


