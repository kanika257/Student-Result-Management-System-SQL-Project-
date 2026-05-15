CREATE DATABASE StudentResultDB;
USE StudentResultDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    department VARCHAR(50)
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
     FOREIGN KEY(student_id) REFERENCES Students(student_id),
    FOREIGN KEY(subject_id) REFERENCES Subjects(subject_id)
);

INSERT INTO Students VALUES
(1, 'Kanika Kumari', 'CSE'),
(2, 'Riya Sharma', 'CSE'),
(3, 'Anjali Verma', 'IT');

INSERT INTO Subjects VALUES
(101, 'Java'),
(102, 'DBMS'),
(103, 'SQL');

INSERT INTO Marks VALUES
(1, 1, 101, 85),
(2, 1, 102, 90),
(3, 1, 103, 88),
(4, 2, 101, 78),
(5, 2, 102, 81),
(6, 2, 103, 80),
(7, 3, 101, 92),
(8, 3, 102, 89),
(9, 3, 103, 95);

SELECT s.student_name,
       SUM(m.marks) AS total_marks,
       AVG(m.marks) AS average_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_name;

SELECT s.student_name, MAX(m.marks) AS highest_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_name;