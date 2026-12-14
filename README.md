# FINAL PROJECT MYSQL - UNIVERSITY COURSE MANAGEMENT SYSTEM 

<img width="1200" height="628" alt="AnimatedLogoCodingGIFbyDataCamp" src="https://github.com/user-attachments/assets/ad11bc9d-c9b3-417b-b2c3-2834cf623a37" />




**Author:** Janvi Tejani
**Project:** Data Digger
**Technology:** MySQL 8.0+
**Tool:** MySQL Workbench
**Course:** Computer Science and Engineering

---


# 🎓 University Course Management System

> A comprehensive relational SQL database designed to manage university students, courses, instructors, academic departments, and student enrollments—demonstrating end-to-end database design, realistic seed data, and 16 progressive SQL queries.

[https://img.shields.io/badge/MySQL-8.0+-4479A1?style=for-the-badge&logo=mysql&logoColor=white]
[https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge]
[https://img.shields.io/badge/Project-Final%20Exam-success?style=for-the-badge]
[https://img.shields.io/badge/Tool-MySQL%20Workbench-blue?style=for-the-badge]

---

## 📌 Project Objective

The **University Course Management System** simulates the core backend data layer of an academic institution. The primary goal of this project is to synthesize and apply a broad range of SQL concepts—from foundational schema creation and CRUD operations to multi-table joins, nested subqueries, aggregations, string/date manipulation, window functions, and conditional `CASE` logic—within a clean, normalized relational database.

---

## 🗂️ Database Architecture & Relationships

The `UniversityCMS` database is built around **five interconnected tables** enforced with primary and foreign key constraints to maintain referential integrity:

>>  🏛️ **Departments**

--- **Fields:** `DepartmentID` *(Primary Key)*, `DepartmentName`

---  **Purpose:** Stores the university's academic departments (e.g., Computer Science, Mathematics, Physics, Data Science, Economics).



>> 👩‍🎓 **Students**

  - **Fields:** `StudentID` *(Primary Key)*, `FirstName`, `LastName`, `Email` *(Unique)*, `BirthDate`, `EnrollmentDate`
    
  - **Purpose:** Maintains student personal profiles, unique contact emails, birth dates, and initial university enrollment dates.



 
>> 📚 **Courses**

  - **Fields:** `CourseID` *(Primary Key)*, `CourseName`, `DepartmentID` *(Foreign Key → Departments)*, `Credits`
    
  - **Purpose:** Catalogs available university courses, their credit weights, and the academic department offering each course.

    

>> 👨‍🏫 **Instructors**

  - **Fields:** `InstructorID` *(Primary Key)*, `FirstName`, `LastName`, `Email` *(Unique)*, `DepartmentID` *(Foreign Key → Departments)*, `Salary`
    
  - **Purpose:** Stores faculty profiles, unique institutional emails, department affiliations, and compensation details.



 >>📝 **Enrollments**

  - **Fields:** `EnrollmentID` *(Primary Key)*, `StudentID` *(Foreign Key → Students)*, `CourseID` *(Foreign Key → Courses)*, `EnrollmentDate`

    
  - **Purpose:** Acts as a junction table linking students to the courses they are enrolled in, along with the date of each course registration.
    

---

## 🚀 Breakdown of Implemented SQL Queries

>> This project implements **16 distinct SQL tasks** covering basic to advanced querying techniques:

### 1️⃣ Core Operations & Filtering

- **Query 1 — Full CRUD Operations:** Demonstrates `INSERT`, `SELECT`, `UPDATE`, and `DELETE` statements across all five tables while honoring foreign key dependency order during deletion.
  
- **Query 2 — Post-2022 Enrollments:** Uses `YEAR(EnrollmentDate) > 2022` to filter students who joined the university after 2022.
  
- **Query 3 — Department Course Lookup:** Joins `Courses` and `Departments` to retrieve courses offered by the **Mathematics** department, capped with `LIMIT 5`.



### 2️⃣ Aggregations & Set Logic


- **Query 4 — Popular Courses (> 5 Students):** Groups enrollments by course and applies `HAVING COUNT(e.StudentID) > 5` to isolate high-enrollment courses.
  
- **Query 5 — Enrolled in Both Courses:** Identifies students enrolled in *both* **Introduction to SQL** and **Data Structures** using `GROUP BY` and `HAVING COUNT(DISTINCT c.CourseName) = 2`.
  
- **Query 6 — Enrolled in Either Course:** Retrieves unique students enrolled in *either* **Introduction to SQL** or **Data Structures** using `DISTINCT` and `IN`.
  
- **Query 7 — Average Course Credits:** Computes the mean credit value across all university courses using `AVG(Credits)`.
  
- **Query 8 — Max Computer Science Salary:** Calculates the highest instructor salary within the **Computer Science** department using `MAX(i.Salary)` and a department join.
  
- **Query 9 — Students per Department:** Counts distinct enrolled students per department using `LEFT JOIN` so departments with zero enrollments are still represented.
  

### 3️⃣ Joins & Subqueries


- **Query 10 — `INNER JOIN`:** Pairs enrolled students with their corresponding course names, excluding students without enrollments.
  
- **Query 11 — `LEFT JOIN`:** Lists every student in the database alongside their courses—preserving students who have not yet enrolled in any course (`NULL`).
  
- **Query 12 — Subquery Filtering (> 10 Students):** Uses a nested subquery on `Enrollments` to find students registered in courses exceeding 10 total students.
  

### 4️⃣ String, Date, Window & Conditional Functions


- **Query 13 — Extract Enrollment Year:** Extracts the four-digit enrollment year from each student's `EnrollmentDate` using `YEAR()`.
  
- **Query 14 — Full Name Formatting:** Combines each instructor's `FirstName` and `LastName` into a single `FullName` column via `CONCAT()`.
  
- **Query 15 — Running Total of Enrollments:** Uses the window function `COUNT(StudentID) OVER (ORDER BY EnrollmentDate, EnrollmentID)` to compute a cumulative enrollment count over time.
  
- **Query 16 — Senior vs. Junior Classification:** Uses a `CASE` expression with `DATE_SUB(CURDATE(), INTERVAL 4 YEAR)` to label students enrolled for more than 4 years as `'Senior'` and all others as `'Junior'`.
  

---

## 🧠 Documented Assumptions

- **Addition of `Salary` in `Instructors`:** The original table specification in the project brief did not list a `Salary` column, yet Query 8 requires finding the maximum salary of Computer Science instructors. A `Salary DECIMAL(10, 2)` column was added with realistic sample data to fulfill this requirement cleanly.

  
- **5-Row Seed Dataset per Table:** Five representative rows were inserted into each table—preserving the original seed records from the prompt and adding three additional rows per table. This ensures non-empty, meaningful outputs for date filtering, `LEFT JOIN` (`NULL` handling), `Senior`/`Junior` classification, and multi-course enrollment checks.

  
- **Empty Threshold Queries (Queries 4 & 12):** Because the dataset contains 5 sample enrollment rows, Queries 4 (`> 5` students) and 12 (`> 10` students) are syntactically complete and ready to run, and will return matching rows once larger enrollment volumes are inserted.

  
- **MySQL 8.0+ Compatibility:** Window functions (`OVER (...)`) and `DATE_SUB` intervals are written using standard **MySQL 8.0+** syntax, tested for **MySQL Workbench**.



---

## 🛠️ How to Set Up & Run

### Using MySQL Workbench

1. Launch **MySQL Workbench** and connect to your local MySQL server.
2. Go to **File > Open SQL Script** and select `university_cms.sql`.
3. Click the **Execute (⚡)** icon to create the `UniversityCMS` database, build all five tables, and insert the sample records.
4. Highlight and run any individual query (`Ctrl + Shift + Enter`) to view its result set.

### Using MySQL Command Line
```bash

### GIVE STARS ✨✨✨

<img width="480" height="480" alt="StarSmileGIFbyHereStudio" src="https://github.com/user-attachments/assets/eba99d12-2c99-4c35-8012-2374099e5600" />

mysql -u your_username -p < university_cms.sql

