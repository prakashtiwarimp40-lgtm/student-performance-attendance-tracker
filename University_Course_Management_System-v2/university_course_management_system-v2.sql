-- ============================================================================
-- Project: University Course Management System (Red & White Skill Education)
-- Ready for: MySQL Workbench (MySQL 8.0+)
-- Instructions: Open this file in MySQL Workbench and click the Lightning Bolt
--               (Execute) icon to run the entire script cleanly.
-- ============================================================================

DROP DATABASE IF EXISTS university_course_management;
CREATE DATABASE university_course_management;
USE university_course_management;

-- Disable Safe Updates temporarily so CRUD UPDATE/DELETE queries run
-- without Error 1175 in MySQL Workbench
SET SQL_SAFE_UPDATES = 0;

-- ----------------------------------------------------------------------------
-- 1. Schema Definition
-- ----------------------------------------------------------------------------

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(120) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL CHECK (Credits > 0),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Note: Salary is included so Query #8 (MAX salary) runs cleanly.
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL DEFAULT 60000.00,
    CONSTRAINT fk_instructors_department
        FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT uq_student_course UNIQUE (StudentID, CourseID)
);

-- ----------------------------------------------------------------------------
-- 2. Sample Data (Seed Records)
-- ----------------------------------------------------------------------------

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
    (1, 'Computer Science'),
    (2, 'Mathematics');

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
    (1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
    (2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
    (101, 'Introduction to SQL', 1, 3),
    (102, 'Data Structures', 2, 4);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
    (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
    (2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 78000.00);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
    (1, 1, 101, '2022-08-01'),
    (2, 2, 102, '2021-08-01');

-- ----------------------------------------------------------------------------
-- 3. Required Queries (1 - 16)
-- ----------------------------------------------------------------------------

-- 1. CRUD Operations on all tables
-- CREATE (INSERT)
INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES ('Alex', 'Patel', 'alex.patel@email.com', '2003-04-12', '2023-08-15');

-- READ (SELECT)
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

-- UPDATE
UPDATE Students
SET Email = 'john.doe.updated@email.com'
WHERE StudentID = 1;

-- DELETE (clean up the test student row)
DELETE FROM Students
WHERE Email = 'alex.patel@email.com';

-- 2. Retrieve students who enrolled after 2022
SELECT *
FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- 3. Retrieve courses offered by the Mathematics department with a limit of 5 courses
SELECT c.CourseID, c.CourseName, c.Credits, d.DepartmentName
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 4. Get the number of students enrolled on each course, filtering for courses with more than 5 students
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS EnrolledStudents
FROM Courses c
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- 5. Find students who are enrolled in both Introduction to SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName, s.Email
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName, s.Email
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- 6. Find students who are either enrolled in Introduction to SQL or Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName, s.Email
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 7. Calculate the average number of credits for all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8. Find the maximum salary of instructors in the Computer Science department
SELECT MAX(i.Salary) AS MaxComputerScienceSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9. Count the number of students enrolled as each department
SELECT d.DepartmentID, d.DepartmentName, COUNT(DISTINCT e.StudentID) AS StudentCount
FROM Departments d
LEFT JOIN Courses c ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10. INNER JOIN: Retrieve students and their corresponding courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

-- 11. LEFT JOIN: Retrieve all students and their corresponding courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseID, c.CourseName, e.EnrollmentDate
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- 12. Subquery: Find students enrolled in courses that have more than 10 students
SELECT s.StudentID, s.FirstName, s.LastName, s.Email
FROM Students s
WHERE s.StudentID IN (
    SELECT e.StudentID
    FROM Enrollments e
    WHERE e.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

-- 13. Extract the year from the EnrollmentDate of students
SELECT StudentID, FirstName, LastName, EnrollmentDate, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14. Concatenate the instructor's first and last name
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName, Email
FROM Instructors;

-- 15. Calculate the running total of students enrolled in courses
SELECT
    CourseID,
    EnrollmentDate,
    COUNT(StudentID) AS DailyEnrollments,
    SUM(COUNT(StudentID)) OVER (ORDER BY EnrollmentDate, CourseID) AS RunningTotalEnrollments
FROM Enrollments
GROUP BY CourseID, EnrollmentDate
ORDER BY EnrollmentDate, CourseID;

-- 16. Label students as 'Senior' or 'Junior' based on their year of enrollment
-- (Enrollment date more than 4 years from current date -> 'Senior', else 'Junior')
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students;

-- Re-enable Safe Updates
SET SQL_SAFE_UPDATES = 1;
