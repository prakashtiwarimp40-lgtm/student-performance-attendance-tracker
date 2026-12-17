-- ============================================================================
-- Project: Student Performance & Attendance Tracker (MySQL)
-- ============================================================================

DROP DATABASE IF EXISTS student_tracker_db;
CREATE DATABASE student_tracker_db;
USE student_tracker_db;

-- ============================================================================
-- 1. DATABASE SCHEMA & RELATIONSHIPS
-- ============================================================================

CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Faculty (
    faculty_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20),
    department_id INT,
    years_of_experience INT DEFAULT 0 CHECK (years_of_experience >= 0),
    CONSTRAINT fk_faculty_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE Students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    dob DATE,
    gender VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    phone_number VARCHAR(20),
    address TEXT,
    admission_date DATE NOT NULL,
    department_id INT,
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE Courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(120) NOT NULL,
    faculty_id INT,
    CONSTRAINT fk_courses_faculty
        FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
        ON UPDATE CASCADE ON DELETE SET NULL
);

-- Task 6: Prevent duplicate enrollments in the same course via UNIQUE constraint
CREATE TABLE Enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT uq_student_course_enrollment UNIQUE (student_id, course_id)
);

CREATE TABLE Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('Present', 'Absent', 'Late') NOT NULL,
    CONSTRAINT fk_attendance_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_attendance_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE Grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) CHECK (marks_obtained BETWEEN 0 AND 100),
    grade VARCHAR(5),
    CONSTRAINT fk_grades_student
        FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_grades_course
        FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT uq_student_course_grade UNIQUE (student_id, course_id)
);

-- ============================================================================
-- SAMPLE SEED DATA
-- ============================================================================

INSERT INTO Departments (department_name) VALUES
    ('Computer Science'),
    ('Mathematics'),
    ('Physics'),
    ('Mechanical Engineering');

INSERT INTO Faculty (name, email, phone_number, department_id, years_of_experience) VALUES
    ('Dr. Alice Vance', 'alice.vance@uni.edu', '555-0101', 1, 8),
    ('Prof. Bob Mercer', 'bob.mercer@uni.edu', '555-0102', 2, 4),
    ('Dr. Carol Lin', 'carol.lin@uni.edu', '555-0103', 3, 10),
    ('Prof. David Kim', NULL, '555-0104', 1, 6),
    ('Dr. Eve Torres', 'eve.torres@uni.edu', '555-0105', 4, 2); -- Not assigned to any course

INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
    ('  Liam Carter  ', '2003-04-12', 'Male', 'liam.carter@stu.edu', '555-1001', '12 Oak St', '2022-08-15', 1),
    ('Sophia Patel', '2004-07-22', 'Female', NULL, '555-1002', '45 Pine Ave', '2023-08-15', 1),
    ('Noah Brooks', '2002-11-03', 'Male', 'noah.brooks@stu.edu', '555-1003', '78 Maple Rd', '2021-08-15', 2),
    ('Emma Rivera', '2004-01-19', 'Female', 'emma.rivera@stu.edu', '555-1004', '90 Cedar Ln', '2024-01-10', 3),
    ('Oliver Grant', '2003-09-05', 'Male', 'oliver.grant@stu.edu', '555-1005', '33 Birch Ct', '2022-08-15', 1),
    ('Mia Alvarez', '2004-02-28', 'Female', 'mia.alvarez@stu.edu', '555-1006', '67 Elm Way', '2024-08-15', NULL); -- Not enrolled in any course

INSERT INTO Courses (course_name, faculty_id) VALUES
    ('Database Systems', 1),
    ('Algorithms', 4),
    ('Linear Algebra', 2),
    ('Quantum Mechanics', 3),
    ('Unassigned Elective', NULL); -- No faculty assigned

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
    (1, 1, '2022-09-01'),
    (1, 2, '2022-09-02'),
    (2, 1, '2023-09-01'),
    (3, 3, '2021-09-01'),
    (4, 4, '2024-02-01'),
    (5, 1, '2022-09-01'),
    (5, 3, '2022-09-03');

INSERT INTO Attendance (student_id, course_id, attendance_date, status) VALUES
    (1, 1, '2025-01-10', 'Present'),
    (1, 1, '2025-01-11', 'Present'),
    (1, 1, '2025-01-12', 'Present'),
    (1, 1, '2025-01-13', 'Present'),
    (2, 1, '2025-01-10', 'Absent'),
    (2, 1, '2025-01-11', 'Absent'),
    (2, 1, '2025-01-12', 'Present'),
    (2, 1, '2025-01-13', 'Absent'),
    (3, 3, '2025-02-05', 'Present'),
    (3, 3, '2025-02-06', 'Late'),
    (4, 4, '2025-02-10', 'Present'),
    (5, 1, '2025-03-01', 'Absent'),
    (5, 1, '2025-03-02', 'Absent'),
    (5, 1, '2025-03-03', 'Absent');

INSERT INTO Grades (student_id, course_id, marks_obtained, grade) VALUES
    (1, 1, 94.00, 'A+'),
    (1, 2, 88.50, 'A'),
    (2, 1, 42.00, 'F'),
    (3, 3, 79.00, 'B+'),
    (4, 4, 91.50, 'A+'),
    (5, 1, 45.00, 'F');

-- ============================================================================
-- TASK 1: CRUD OPERATIONS
-- ============================================================================

-- 1a. Insert new student, faculty, course, and enrollment
INSERT INTO Students (name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES ('Lucas Meyer', '2004-05-14', 'Male', 'lucas.meyer@stu.edu', '555-1007', '101 Pine St', '2024-08-15', 1);

INSERT INTO Faculty (name, email, phone_number, department_id, years_of_experience)
VALUES ('Dr. Hannah Park', 'hannah.park@uni.edu', '555-0106', 1, 5);

INSERT INTO Courses (course_name, faculty_id)
VALUES ('Operating Systems', LAST_INSERT_ID());

INSERT INTO Enrollments (student_id, course_id, enrollment_date)
VALUES (
    (SELECT student_id FROM Students WHERE email = 'lucas.meyer@stu.edu'),
    (SELECT course_id FROM Courses WHERE course_name = 'Operating Systems'),
    CURDATE()
);

-- 1b. Update student contact details
UPDATE Students
SET email = 'sophia.patel.new@stu.edu',
    phone_number = '555-9999',
    address = '202 Highland Ave'
WHERE student_id = 2;

-- 1c. Delete a dropped-out student (cascades to Enrollments, Attendance, Grades)
DELETE FROM Students
WHERE student_id = 6;

-- ============================================================================
-- TASK 2: SQL CLAUSES (WHERE, HAVING, LIMIT)
-- ============================================================================

-- 2a. Students enrolled in the Computer Science Department
SELECT s.student_id, s.name, s.email, d.department_name
FROM Students s
JOIN Departments d ON s.department_id = d.department_id
WHERE d.department_name = 'Computer Science';

-- 2b. Top 10 highest-scoring students
SELECT s.student_id, s.name, c.course_name, g.marks_obtained, g.grade
FROM Grades g
JOIN Students s ON g.student_id = s.student_id
JOIN Courses c ON g.course_id = c.course_id
ORDER BY g.marks_obtained DESC
LIMIT 10;

-- 2c. Students with attendance below 75% (counting 'Present' and 'Late' as attended)
SELECT
    s.student_id,
    s.name,
    COUNT(a.attendance_id) AS total_classes,
    SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) AS attended_classes,
    ROUND(
        (SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
        / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_percentage
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;

-- ============================================================================
-- TASK 3: SQL OPERATORS (AND, OR, NOT)
-- ============================================================================

-- 3a. Students with attendance below 50% AND failing (marks < 50)
SELECT
    s.student_id,
    s.name,
    ROUND(
        (SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
        / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_pct,
    AVG(g.marks_obtained) AS avg_marks
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
HAVING attendance_pct < 50 AND avg_marks < 50;

-- 3b. Students who scored above 90 OR have perfect (100%) attendance
SELECT DISTINCT s.student_id, s.name
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
LEFT JOIN Attendance a ON s.student_id = a.student_id
WHERE g.marks_obtained > 90
   OR s.student_id IN (
       SELECT student_id
       FROM Attendance
       GROUP BY student_id
       HAVING COUNT(*) > 0
          AND SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) = COUNT(*)
   );

-- 3c. Faculty members NOT assigned to any course
SELECT f.faculty_id, f.name, f.email
FROM Faculty f
WHERE NOT EXISTS (
    SELECT 1
    FROM Courses c
    WHERE c.faculty_id = f.faculty_id
);

-- ============================================================================
-- TASK 4: SORTING & GROUPING DATA (ORDER BY, GROUP BY)
-- ============================================================================

-- 4a. List students alphabetically by name
SELECT student_id, TRIM(name) AS student_name, email, admission_date
FROM Students
ORDER BY TRIM(name) ASC;

-- 4b. Count students enrolled in each department
SELECT
    d.department_id,
    d.department_name,
    COUNT(s.student_id) AS student_count
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name
ORDER BY student_count DESC, d.department_name ASC;

-- 4c. Average marks per course
SELECT
    c.course_id,
    c.course_name,
    ROUND(AVG(g.marks_obtained), 2) AS average_marks
FROM Courses c
LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name
ORDER BY average_marks DESC;

-- ============================================================================
-- TASK 5: AGGREGATE FUNCTIONS (SUM, AVG, MAX, MIN, COUNT)
-- ============================================================================

-- 5a. Average attendance percentage across students
SELECT
    ROUND(AVG(student_att_pct), 2) AS avg_attendance_percentage
FROM (
    SELECT
        student_id,
        (SUM(CASE WHEN status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
        / NULLIF(COUNT(*), 0) AS student_att_pct
    FROM Attendance
    GROUP BY student_id
) AS att_summary;

-- 5b. Highest and lowest marks obtained in each course
SELECT
    c.course_id,
    c.course_name,
    MAX(g.marks_obtained) AS highest_marks,
    MIN(g.marks_obtained) AS lowest_marks,
    COUNT(g.grade_id) AS graded_count
FROM Courses c
LEFT JOIN Grades g ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- 5c. Total number of students per department
SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- ============================================================================
-- TASK 6: PRIMARY & FOREIGN KEY RELATIONSHIPS (VERIFICATION)
-- ============================================================================

-- Inspect foreign key constraints across the schema
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'student_tracker_db'
  AND REFERENCED_TABLE_NAME IS NOT NULL;

-- ============================================================================
-- TASK 7: JOINS
-- ============================================================================

-- 7a. INNER JOIN: Student details along with their department
SELECT
    s.student_id,
    TRIM(s.name) AS name,
    s.email,
    d.department_name
FROM Students s
INNER JOIN Departments d ON s.department_id = d.department_id;

-- 7b. LEFT JOIN: Students who have NOT enrolled in any course
SELECT
    s.student_id,
    TRIM(s.name) AS name,
    s.email
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 7c. RIGHT JOIN: Courses that have NO faculty assigned
SELECT
    c.course_id,
    c.course_name,
    f.name AS faculty_name
FROM Faculty f
RIGHT JOIN Courses c ON f.faculty_id = c.faculty_id
WHERE c.faculty_id IS NULL;

-- 7d. FULL OUTER JOIN emulation: Students without grades (and ungraded rows if any)
SELECT
    s.student_id,
    TRIM(s.name) AS student_name,
    g.course_id,
    g.marks_obtained,
    g.grade
FROM Students s
LEFT JOIN Grades g ON s.student_id = g.student_id
WHERE g.grade_id IS NULL

UNION ALL

SELECT
    s.student_id,
    TRIM(s.name) AS student_name,
    g.course_id,
    g.marks_obtained,
    g.grade
FROM Students s
RIGHT JOIN Grades g ON s.student_id = g.student_id
WHERE s.student_id IS NULL;

-- ============================================================================
-- TASK 8: SUBQUERIES
-- ============================================================================

-- 8a. Students with marks above the overall average score
SELECT DISTINCT
    s.student_id,
    TRIM(s.name) AS name,
    g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM Grades
);

-- 8b. Courses taught by faculty with at least 5 years of experience
SELECT course_id, course_name, faculty_id
FROM Courses
WHERE faculty_id IN (
    SELECT faculty_id
    FROM Faculty
    WHERE years_of_experience >= 5
);

-- 8c. Students who have missed more than 10 classes ('Absent')
SELECT student_id, TRIM(name) AS name
FROM Students
WHERE student_id IN (
    SELECT student_id
    FROM Attendance
    WHERE status = 'Absent'
    GROUP BY student_id
    HAVING COUNT(*) > 10
);

-- ============================================================================
-- TASK 9: DATE & TIME FUNCTIONS
-- ============================================================================

-- 9a. Extract month from attendance_date to analyze attendance trends
SELECT
    MONTH(attendance_date) AS attendance_month,
    MONTHNAME(attendance_date) AS month_name,
    COUNT(*) AS total_records,
    SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN status = 'Absent' THEN 1 ELSE 0 END) AS absent_count
FROM Attendance
GROUP BY MONTH(attendance_date), MONTHNAME(attendance_date)
ORDER BY attendance_month;

-- 9b. Number of years since a student's admission
SELECT
    student_id,
    TRIM(name) AS name,
    admission_date,
    TIMESTAMPDIFF(YEAR, admission_date, CURDATE()) AS years_since_admission
FROM Students;

-- 9c. Format attendance_date as DD-MM-YYYY
SELECT
    attendance_id,
    student_id,
    course_id,
    DATE_FORMAT(attendance_date, '%d-%m-%Y') AS formatted_date,
    status
FROM Attendance;

-- ============================================================================
-- TASK 10: STRING MANIPULATION FUNCTIONS
-- ============================================================================

-- 10a. Convert all faculty names to UPPERCASE
SELECT
    faculty_id,
    UPPER(name) AS uppercase_name,
    COALESCE(email, 'Email Not Provided') AS email
FROM Faculty;

-- 10b. Trim unnecessary spaces from student names
SELECT
    student_id,
    name AS raw_name,
    TRIM(name) AS trimmed_name
FROM Students;

-- 10c. Replace NULL email fields with "Email Not Provided"
SELECT
    student_id,
    TRIM(name) AS name,
    COALESCE(email, 'Email Not Provided') AS email
FROM Students;

-- ============================================================================
-- TASK 11: WINDOW FUNCTIONS
-- ============================================================================

-- 11a. Rank students based on their overall (average) marks
SELECT
    student_id,
    student_name,
    overall_marks,
    RANK() OVER (ORDER BY overall_marks DESC) AS rank_pos,
    DENSE_RANK() OVER (ORDER BY overall_marks DESC) AS dense_rank_pos
FROM (
    SELECT
        s.student_id,
        TRIM(s.name) AS student_name,
        ROUND(AVG(g.marks_obtained), 2) AS overall_marks
    FROM Students s
    JOIN Grades g ON s.student_id = g.student_id
    GROUP BY s.student_id, s.name
) AS student_scores;

-- 11b. Cumulative attendance percentage per course (ordered by date)
SELECT
    course_id,
    attendance_date,
    present_in_day,
    total_in_day,
    ROUND(
        (SUM(present_in_day) OVER (PARTITION BY course_id ORDER BY attendance_date ROWS UNBOUNDED PRECEDING) * 100.0)
        / NULLIF(SUM(total_in_day) OVER (PARTITION BY course_id ORDER BY attendance_date ROWS UNBOUNDED PRECEDING), 0),
        2
    ) AS cumulative_attendance_pct
FROM (
    SELECT
        course_id,
        attendance_date,
        SUM(CASE WHEN status IN ('Present', 'Late') THEN 1 ELSE 0 END) AS present_in_day,
        COUNT(*) AS total_in_day
    FROM Attendance
    GROUP BY course_id, attendance_date
) AS daily_course_att;

-- 11c. Running total of students enrolled per month
SELECT
    enrollment_month,
    monthly_enrollments,
    SUM(monthly_enrollments) OVER (ORDER BY enrollment_month ROWS UNBOUNDED PRECEDING) AS running_total_enrollments
FROM (
    SELECT
        DATE_FORMAT(enrollment_date, '%Y-%m') AS enrollment_month,
        COUNT(*) AS monthly_enrollments
    FROM Enrollments
    GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m')
) AS monthly_stats
ORDER BY enrollment_month;

-- ============================================================================
-- TASK 12: SQL CASE EXPRESSIONS
-- ============================================================================

-- 12a. Student performance levels based on marks_obtained
SELECT
    g.grade_id,
    s.student_id,
    TRIM(s.name) AS student_name,
    c.course_name,
    g.marks_obtained,
    CASE
        WHEN g.marks_obtained > 90 THEN 'Excellent'
        WHEN g.marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM Grades g
JOIN Students s ON g.student_id = s.student_id
JOIN Courses c ON g.course_id = c.course_id;

-- 12b. Categorize attendance records/summaries (>80% Regular, 50%-80% Irregular, else Defaulter)
SELECT
    s.student_id,
    TRIM(s.name) AS student_name,
    ROUND(
        (SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
        / NULLIF(COUNT(a.attendance_id), 0),
        2
    ) AS attendance_percentage,
    CASE
        WHEN (SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
             / NULLIF(COUNT(a.attendance_id), 0) > 80 THEN 'Regular'
        WHEN (SUM(CASE WHEN a.status IN ('Present', 'Late') THEN 1 ELSE 0 END) * 100.0)
             / NULLIF(COUNT(a.attendance_id), 0) >= 50 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;
