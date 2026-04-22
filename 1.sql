create database m;
use m;
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    instructor_name VARCHAR(100)
);
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10, 2),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
);
INSERT INTO Instructors (instructor_id, instructor_name) VALUES 
(5, 'Trần Văn A'),
(2, 'Nguyễn Văn B');
INSERT INTO Courses (course_id, title, price, instructor_id) VALUES 
(1, 'Nhập môn SQL', 100.00, 5),   
(2, 'Lập trình Web', 200.00, 5),  
(3, 'Thiết kế hệ thống', 100.00, 5), 
(4, 'AI cho người mới', 500.00, 2); 
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
); 