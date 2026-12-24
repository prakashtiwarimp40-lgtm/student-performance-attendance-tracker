# University Course Management System (SQL Project)

A complete relational database project built in **MySQL 8.0+** for the **Red & White Skill Education** Final Project. This project demonstrates database design, constraints, CRUD operations, joins, subqueries, date/string functions, window functions, and conditional logic using `CASE`.

---

## Project Structure

* `university_course_management_system-v2.sql` — Complete MySQL Workbench–ready script containing database creation, table definitions, sample seed data, and all 16 required queries.
* `README.md` — Documentation and setup guide for running the project.

---

## Database Schema

The `university_course_management` database consists of five related tables:

| Table | Description | Key Fields |
| :--- | :--- | :--- |
| **`Departments`** | Stores academic department details. | `DepartmentID` (PK), `DepartmentName` (UNIQUE) |
| **`Students`** | Stores student personal and enrollment info. | `StudentID` (PK), `FirstName`, `LastName`, `Email` (UNIQUE), `BirthDate`, `EnrollmentDate` |
| **`Courses`** | Stores courses offered by each department. | `CourseID` (PK), `CourseName`, `DepartmentID` (FK), `Credits` |
| **`Instructors`** | Stores instructor details and salaries. | `InstructorID` (PK), `FirstName`, `LastName`, `Email` (UNIQUE), `DepartmentID` (FK), `Salary` |
| **`Enrollments`** | Junction table linking students to courses. | `EnrollmentID` (PK), `StudentID` (FK), `CourseID` (FK), `EnrollmentDate` |

> **Note on Schema:** The `Salary` column was added to the `Instructors` table (with sample values) so that **Query #8** (`MAX(Salary)` for Computer Science instructors) executes without errors.

---

## How to Run in MySQL Workbench

1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Go to **File → Open SQL Script...** and select `university_course_management_system-v2.sql`.
3. Click the **Lightning Bolt (⚡)** icon in the toolbar to execute the entire script.
4. Refresh the **Schemas** panel on the left to view the `university_course_management` database and its tables.

> **Safe Updates:** The script temporarily sets `SET SQL_SAFE_UPDATES = 0;` at the top and re-enables it (`SET SQL_SAFE_UPDATES = 1;`) at the bottom so the `UPDATE` and `DELETE` queries in Query #1 run cleanly without triggering MySQL Workbench **Error Code: 1175**.

---

## Queries Included (1–16)

 1. **CRUD Operations** — `INSERT`, `SELECT`, `UPDATE`, and `DELETE` across the tables.
 2. **Date Filtering** — Retrieve students enrolled after `2022-12-31`.
 3. **Department Courses with Limit** — Courses offered by the Mathematics department (`LIMIT 5`).
 4. **Course Enrollment Count** — Number of students enrolled per course, filtered with `HAVING COUNT(...) > 5`.
 5. **Intersection Query** — Students enrolled in **both** *Introduction to SQL* and *Data Structures*.
 6. **Union/OR Query** — Students enrolled in **either** *Introduction to SQL* or *Data Structures*.
 7. **Average Credits** — Calculate the average number of credits across all courses.
 8. **Max Salary** — Maximum salary of instructors in the Computer Science department.
 9. **Department Enrollment Count** — Count of unique students enrolled in each department.
10. **INNER JOIN** — Retrieve students and their corresponding enrolled courses.
11. **LEFT JOIN** — Retrieve all students and their corresponding courses, if any.
12. **Subquery** — Find students enrolled in courses with more than 10 students.
13. **Date Extraction** — Extract the enrollment year from `EnrollmentDate` using `YEAR()`.
14. **String Concatenation** — Combine instructors' first and last names using `CONCAT()`.
15. **Window Function** — Calculate the running total of students enrolled in courses using `SUM(...) OVER (...)`.
16. **CASE Expression** — Label students as `'Senior'` (> 4 years since enrollment) or `'Junior'`.

---

## Notes on Sample Data

The project includes the sample records from the original specification (2 departments, 2 students, 2 courses, 2 instructors, and 2 enrollments). Because of the small seed dataset, threshold-based queries (**Query #4** for `> 5` students and **Query #12** for `> 10` students) will return **0 rows** until additional test enrollments are inserted.