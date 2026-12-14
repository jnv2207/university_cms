CREATE DATABASE IF NOT EXISTS UniversityCMS;
USE UniversityCMS;

-- ==========================================
-- 1. TABLE CREATION
-- ==========================================

-- Departments Table
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

-- Students Table
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    BirthDate DATE,
    EnrollmentDate DATE
);

-- Courses Table
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Instructors Table (Salary added to support Query 8)
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT,
    Salary DECIMAL(10, 2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Enrollments Table
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

-- ==========================================
-- 2. INSERT 5 SAMPLE ROWS INTO EACH TABLE
-- ==========================================

-- Departments (5 rows)
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics'),
(4, 'Data Science'),
(5, 'Economics');

-- Students (5 rows)
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Alex', 'Brown', 'alex.brown@email.com', '2002-03-10', '2023-08-15'),
(4, 'Priya', 'Patel', 'priya.patel@email.com', '2003-11-05', '2024-01-10'),
(5, 'Liam', 'Wilson', 'liam.wilson@email.com', '2001-07-19', '2024-08-01');

-- Courses (5 rows)
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4),
(103, 'Linear Algebra', 2, 3),
(104, 'Database Systems', 1, 4),
(105, 'Machine Learning Basics', 4, 4);

-- Instructors (5 rows)
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 78000.00),
(3, 'Carol', 'White', 'carol.white@univ.com', 3, 82000.00),
(4, 'David', 'Kim', 'david.kim@univ.com', 1, 92000.00),
(5, 'Eva', 'Garcia', 'eva.garcia@univ.com', 4, 89000.00);

-- Enrollments (5 rows)
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 1, 102, '2022-08-05'),
(4, 3, 103, '2023-08-15'),
(5, 4, 104, '2024-01-10');

-- ==========================================
-- 3. QUERIES TO PERFORM (1 TO 16)
-- ==========================================

-- 1. Perform CRUD Operations on all tables
-- CREATE
INSERT INTO Departments VALUES (6, 'Biology');
INSERT INTO Students VALUES (6, 'Maya', 'Lin', 'maya.lin@email.com', '2002-09-12', '2024-08-20');
INSERT INTO Courses VALUES (106, 'Genetics', 6, 3);
INSERT INTO Instructors VALUES (6, 'Frank', 'Miller', 'frank.miller@univ.com', 6, 76000.00);
INSERT INTO Enrollments VALUES (6, 6, 106, '2024-08-20');

-- READ
SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

-- UPDATE
UPDATE Departments SET DepartmentName = 'Molecular Biology' WHERE DepartmentID = 6;
UPDATE Students SET Email = 'maya.lin.new@email.com' WHERE StudentID = 6;
UPDATE Courses SET Credits = 4 WHERE CourseID = 106;
UPDATE Instructors SET Salary = 79000.00 WHERE InstructorID = 6;
UPDATE Enrollments SET EnrollmentDate = '2024-08-25' WHERE EnrollmentID = 6;

-- DELETE (in reverse dependency order)
DELETE FROM Enrollments WHERE EnrollmentID = 6;
DELETE FROM Students WHERE StudentID = 6;
DELETE FROM Courses WHERE CourseID = 106;
DELETE FROM Instructors WHERE InstructorID = 6;
DELETE FROM Departments WHERE DepartmentID = 6;

-- 2. Retrieve students who enrolled after 2022
SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- 3. Retrieve courses offered by the Mathematics department with a limit of 5 courses
SELECT c.*
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 4. Get the number of students enrolled in each course, filtering for courses with more than 5 students
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS EnrolledStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- 5. Find students who are enrolled in both Introduction to SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- 6. Find students who are either enrolled in Introduction to SQL or Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 7. Calculate the average number of credits for all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8. Find the maximum salary of instructors in the Computer Science department
SELECT MAX(i.Salary) AS MaxCSSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Count the number of students enrolled in each department
SELECT d.DepartmentID, d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10. INNER JOIN: Retrieve students and their corresponding courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

-- 11. LEFT JOIN: Retrieve all students and their corresponding courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- 12. Subquery: Find students enrolled in courses that have more than 10 students
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13. Extract the year from the EnrollmentDate of students
SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Concatenate the instructor's first and last name
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- 15. Calculate the running total of students enrolled in courses
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(StudentID) OVER (ORDER BY EnrollmentDate, EnrollmentID) AS RunningTotalStudents
FROM Enrollments;

-- 16. Label students as 'Senior' or 'Junior' based on their year of enrollment
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students;
