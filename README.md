# 🎓 UNIVERSITY MANAGEMENT SYSTEM

### A MySQL Database Management Project

![MySQL](https://img.shields.io/badge/Database-MySQL-blue?logo=mysql)
![SQL](https://img.shields.io/badge/Language-SQL-orange)
![Project](https://img.shields.io/badge/Project-University%20Management-purple)
![Status](https://img.shields.io/badge/Status-Completed-success)
![Level](https://img.shields.io/badge/Level-Beginner%20Friendly-brightgreen)

---

## 📌 TABLE OF CONTENTS

1. Project Overview
2. Project Objectives
3. Project Description
4. Technologies Used
5. Database Information
6. Database Structure
7. Tables Description
8. Students Table
9. Courses Table
10. Instructors Table
11. Enrollments Table
12. Departments Table
13. Database Relationships
14. SQL Concepts Used
15. CRUD Operations
16. Data Manipulation
17. SQL Joins
18. Aggregate Functions
19. Subqueries
20. Window Functions
21. Conditional Statements
22. Date Functions
23. String Functions
24. Queries and Analysis
25. Sample SQL Queries
26. Project Workflow
27. How to Run the Project
28. Expected Outputs
29. Key Learnings
30. Project Benefits
31. Future Improvements
32. Project Limitations
33. Conclusion
34. Author

---

# 1. 📖 PROJECT OVERVIEW

The **University Management System** is a database management project developed using MySQL.

The main purpose of this project is to organize and manage university-related information in a structured database.

It maintains information about:

- Students
- Courses
- Instructors
- Enrollments
- Departments

The project demonstrates how SQL can be used to store, retrieve, update, delete, and analyze data efficiently.

It also includes different SQL concepts such as JOINs, subqueries, aggregate functions, window functions, and conditional statements.

---

# 2. 🎯 PROJECT OBJECTIVES

The main objectives of this project are:

- To create a structured university database.
- To manage student information.
- To maintain course details.
- To store instructor information.
- To manage student course enrollments.
- To organize department information.
- To perform CRUD operations.
- To retrieve information using SQL queries.
- To understand relationships between tables.
- To analyze data using SQL functions.

---

# 3. 📝 PROJECT DESCRIPTION

This project represents a basic university database system.

It contains five main tables that store different types of university information.

Each table has its own primary key to uniquely identify records.

The Enrollments table connects students with their selected courses.

Foreign key constraints are implemented in the Enrollments table to maintain relationships with the Students and Courses tables.

The project also includes practical SQL queries to perform data analysis.

---

# 4. 🛠️ TECHNOLOGIES USED

| Technology | Purpose |
|---|---|
| MySQL | Database Management |
| MySQL Workbench | SQL Development Environment |
| SQL | Query Language |
| Relational Database | Data Organization |

### Software Requirements

- MySQL Server
- MySQL Workbench
- Windows / Linux / macOS
- Basic SQL Knowledge

---

# 5. 🗄️ DATABASE INFORMATION

### Database Name

`university_management_system`

### Database Creation

```sql
CREATE DATABASE university_management_system;

USE university_management_system;
```

### Database Overview

The database contains five tables:

1. Students
2. Courses
3. Instructors
4. Enrollments
5. Departments

Each table stores specific information related to university operations.

---

# 6. 📊 DATABASE STRUCTURE

The database is divided into five tables.

| Table Name | Description |
|---|---|
| Students | Stores student details |
| Courses | Stores course information |
| Instructors | Stores instructor details |
| Enrollments | Stores student enrollment records |
| Departments | Stores department information |

### Main Database Features

- Primary Keys
- Foreign Keys
- Data Types
- INSERT Statements
- UPDATE Statements
- DELETE Statements
- SELECT Statements
- Table Relationships

---

# 7. 👨‍🎓 STUDENTS TABLE

The Students table stores personal and enrollment information about students.

### Columns

| Column | Data Type | Description |
|---|---|---|
| studentid | INT | Unique student ID |
| firstname | VARCHAR(50) | First name |
| lastname | VARCHAR(50) | Last name |
| email | VARCHAR(100) | Email address |
| birthdate | DATE | Date of birth |
| enrollmentdate | DATE | Enrollment date |

### Primary Key

`studentid`

### Sample SQL Query

```sql
SELECT * FROM students;
```

### Operations Performed

- Insert new students.
- Display student information.
- Update student details.
- Delete student records.
- Filter students using conditions.

---

# 8. 📚 COURSES TABLE

The Courses table stores information about different university courses.

### Columns

| Column | Data Type | Description |
|---|---|---|
| courseid | INT | Unique course ID |
| coursename | VARCHAR(100) | Course name |
| departmentid | INT | Department ID |
| credits | INT | Course credits |

### Primary Key

`courseid`

### Sample SQL Query

```sql
SELECT * FROM courses;
```

### Operations Performed

- Add new courses.
- Display available courses.
- Update course names.
- Delete course records.
- Calculate average course credits.

---

# 9. 👨‍🏫 INSTRUCTORS TABLE

The Instructors table stores information about university instructors.

### Columns

| Column | Data Type | Description |
|---|---|---|
| instructorid | INT | Unique instructor ID |
| firstname | VARCHAR(50) | First name |
| lastname | VARCHAR(50) | Last name |
| email | VARCHAR(100) | Email address |
| departmentid | INT | Department ID |
| salary | DECIMAL(10,2) | Instructor salary |

### Primary Key

`instructorid`

### Sample SQL Query

```sql
SELECT * FROM instructors;
```

### Operations Performed

- Insert instructor records.
- Retrieve instructor details.
- Update instructor information.
- Delete instructor records.
- Add salary information.
- Find maximum instructor salary.

---

# 10. 📝 ENROLLMENTS TABLE

The Enrollments table connects students with courses.

It maintains information about which student is enrolled in which course.

### Columns

| Column | Data Type | Description |
|---|---|---|
| enrollmentid | INT | Unique enrollment ID |
| studentid | INT | Student ID |
| courseid | INT | Course ID |
| enrollmentdate | DATE | Enrollment date |

### Primary Key

`enrollmentid`

### Foreign Keys

- `studentid` references Students.
- `courseid` references Courses.

### Sample SQL Query

```sql
SELECT * FROM enrollments;
```

### Operations Performed

- Add student enrollments.
- Display enrollment records.
- Update course enrollment.
- Delete enrollment records.
- Count students enrolled in courses.

---

# 11. 🏢 DEPARTMENTS TABLE

The Departments table stores information about university departments.

### Columns

| Column | Data Type | Description |
|---|---|---|
| departmentid | INT | Unique department ID |
| departmentname | VARCHAR(100) | Department name |

### Primary Key

`departmentid`

### Sample SQL Query

```sql
SELECT * FROM departments;
```

### Available Departments

- Computer Science
- Mathematics
- Business Administration
- Physics
- English Literature

---

# 12. 🔗 DATABASE RELATIONSHIPS

The project uses relational database concepts.

### Relationships

**Students and Enrollments**

One student can have multiple enrollment records.

**Courses and Enrollments**

One course can have multiple enrollment records.

**Departments and Courses**

The department ID is used to associate courses with departments in SQL queries.

**Departments and Instructors**

The department ID is used to associate instructors with departments.

### Foreign Key Relationships

```sql
FOREIGN KEY (studentid)
REFERENCES students(studentid);

FOREIGN KEY (courseid)
REFERENCES courses(courseid);
```

These constraints help maintain referential integrity.

---

# 13. 💡 SQL CONCEPTS USED

The following SQL concepts are implemented in this project.

| SQL Concept | Purpose |
|---|---|
| CREATE | Create database and tables |
| INSERT | Add records |
| SELECT | Retrieve records |
| UPDATE | Modify records |
| DELETE | Remove records |
| WHERE | Filter records |
| ORDER BY | Sort records |
| GROUP BY | Group records |
| HAVING | Filter grouped results |
| LIMIT | Restrict output rows |
| JOIN | Combine tables |
| DISTINCT | Remove duplicates |
| Subqueries | Nested SQL queries |
| CASE | Conditional logic |
| Window Functions | Perform calculations across rows |

---

# 14. 🔄 CRUD OPERATIONS

CRUD stands for:

- Create
- Read
- Update
- Delete

These four operations are fundamental to database management.

### 1. CREATE / INSERT

Used to insert new records into a table.

```sql
INSERT INTO students
VALUES
(99, 'test', 'student',
'test.student@gmail.com',
'2002-01-01', '2024-08-01');
```

### 2. READ / SELECT

Used to retrieve existing records.

```sql
SELECT * FROM students;
```

### 3. UPDATE

Used to modify existing records.

```sql
UPDATE students
SET firstname = 'updated'
WHERE studentid = 99;
```

### 4. DELETE

Used to remove existing records.

```sql
DELETE FROM students
WHERE studentid = 99;
```

### CRUD Implementation

CRUD operations are performed on all five tables:

- Students
- Courses
- Instructors
- Enrollments
- Departments

---

# 15. ✏️ DATA MANIPULATION

Data manipulation is used to modify existing database records.

### INSERT Statement

Adds new records.

### UPDATE Statement

Changes existing information.

### DELETE Statement

Removes unwanted records.

### ALTER TABLE

Modifies the structure of an existing table.

Example:

```sql
ALTER TABLE instructors
ADD salary DECIMAL(10,2);
```

This query adds a salary column to the Instructors table.

---

# 16. 🔍 SQL JOINS

JOIN operations are used to retrieve related information from multiple tables.

### INNER JOIN

Returns matching records from both tables.

Example:

```sql
SELECT
s.studentid,
s.firstname,
s.lastname,
c.coursename
FROM students s
INNER JOIN enrollments e
ON s.studentid = e.studentid
INNER JOIN courses c
ON e.courseid = c.courseid;
```

### LEFT JOIN

Returns all records from the left table and matching records from the right table.

Example:

```sql
SELECT
s.studentid,
s.firstname,
s.lastname,
c.coursename
FROM students s
LEFT JOIN enrollments e
ON s.studentid = e.studentid
LEFT JOIN courses c
ON e.courseid = c.courseid;
```

### Benefits of JOIN

- Combines related information.
- Reduces data duplication in query results.
- Helps retrieve meaningful information.
- Supports relational database analysis.

---

# 17. 📈 AGGREGATE FUNCTIONS

Aggregate functions perform calculations on multiple records.

### COUNT()

Counts the number of records.

```sql
SELECT COUNT(*) FROM students;
```

### SUM()

Calculates the total value.

### AVG()

Calculates the average value.

```sql
SELECT AVG(credits)
AS average_credits
FROM courses;
```

### MAX()

Returns the maximum value.

```sql
SELECT MAX(salary)
FROM instructors;
```

### MIN()

Returns the minimum value.

### GROUP BY

Groups records based on a column.

### HAVING

Filters grouped records based on a condition.

Example:

```sql
SELECT
c.coursename,
COUNT(e.studentid) AS total_students
FROM courses c
INNER JOIN enrollments e
ON c.courseid = e.courseid
GROUP BY c.courseid, c.coursename
HAVING COUNT(e.studentid) > 5;
```

---

# 18. 🔎 SUBQUERIES

A subquery is a query written inside another SQL query.

It helps retrieve data based on the result of another query.

### Example

```sql
SELECT studentid, firstname, lastname
FROM students
WHERE studentid IN
(
    SELECT studentid
    FROM enrollments
    WHERE courseid IN
    (
        SELECT courseid
        FROM enrollments
        GROUP BY courseid
        HAVING COUNT(studentid) > 10
    )
);
```

### Purpose

- Retrieve students enrolled in popular courses.
- Perform nested filtering.
- Compare data from different tables.
- Solve complex database questions.

---

# 19. 🪟 WINDOW FUNCTIONS

Window functions perform calculations across a set of related rows without combining them into a single result row.

### Running Total Example

```sql
SELECT
enrollmentid,
courseid,
studentid,
COUNT(studentid) OVER
(
    ORDER BY enrollmentid
) AS running_total
FROM enrollments;
```

### Benefits

- Calculate running totals.
- Analyze records in sequence.
- Perform advanced data analysis.
- Maintain individual row information.

---

# 20. ⚙️ CONDITIONAL STATEMENTS

The CASE statement is used to apply conditional logic in SQL.

### Example

```sql
SELECT
studentid,
firstname,
lastname,
enrollmentdate,
CASE
    WHEN enrollmentdate <
    DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
    THEN 'senior'
    ELSE 'junior'
END AS student_status
FROM students;
```

### Purpose

- Categorize student records.
- Apply conditional logic.
- Generate meaningful labels.
- Create calculated output columns.

---

# 21. 📅 DATE FUNCTIONS

Date functions help work with date-related information.

### YEAR()

Extracts the year from a date.

```sql
SELECT
studentid,
firstname,
YEAR(enrollmentdate) AS enrollment_year
FROM students;
```

### CURDATE()

Returns the current date.

### DATE_SUB()

Subtracts a specified time interval from a date.

### Applications

- Find enrollment years.
- Compare enrollment dates.
- Categorize students.
- Perform date-based filtering.

---

# 22. 🔤 STRING FUNCTIONS

String functions are used to manipulate text values.

### CONCAT()

Combines multiple strings.

```sql
SELECT
instructorid,
CONCAT(firstname, ' ', lastname)
AS instructor_name
FROM instructors;
```

### Applications

- Combine first and last names.
- Generate full names.
- Format text output.
- Improve query readability.

---

# 23. 📊 QUERIES AND DATA ANALYSIS

The project includes different SQL queries to analyze university information.

### Query 1: Display All Students

```sql
SELECT * FROM students;
```

### Query 2: Students Enrolled After 2023

```sql
SELECT *
FROM students
WHERE enrollmentdate >= '2023-01-01';
```

### Query 3: Mathematics Department Courses

```sql
SELECT
c.courseid,
c.coursename,
d.departmentname,
c.credits
FROM courses c
INNER JOIN departments d
ON c.departmentid = d.departmentid
WHERE d.departmentname = 'mathematics'
LIMIT 5;
```

### Query 4: Courses With More Than Five Students

```sql
SELECT
c.coursename,
COUNT(e.studentid) AS total_students
FROM courses c
INNER JOIN enrollments e
ON c.courseid = e.courseid
GROUP BY c.courseid, c.coursename
HAVING COUNT(e.studentid) > 5;
```

### Query 5: Average Course Credits

```sql
SELECT AVG(credits)
AS average_credits
FROM courses;
```

### Query 6: Maximum Computer Science Instructor Salary

```sql
SELECT MAX(i.salary) AS maximum_salary
FROM instructors i
INNER JOIN departments d
ON i.departmentid = d.departmentid
WHERE d.departmentname = 'computer science';
```

### Query 7: Total Students Per Department

```sql
SELECT
d.departmentname,
COUNT(DISTINCT e.studentid) AS total_students
FROM departments d
INNER JOIN courses c
ON d.departmentid = c.departmentid
INNER JOIN enrollments e
ON c.courseid = e.courseid
GROUP BY d.departmentid, d.departmentname;
```

### Query 8: Display Student and Course Details

```sql
SELECT
s.studentid,
s.firstname,
s.lastname,
c.courseid,
c.coursename
FROM students s
INNER JOIN enrollments e
ON s.studentid = e.studentid
INNER JOIN courses c
ON e.courseid = c.courseid;
```

### Query 9: Display Unique Students

```sql
SELECT DISTINCT
s.studentid,
s.firstname,
s.lastname
FROM students s
INNER JOIN enrollments e
ON s.studentid = e.studentid
INNER JOIN courses c
ON e.courseid = c.courseid
WHERE c.coursename IN
('introduction to sql', 'data structures');
```

### Query 10: Student Enrollment Year

```sql
SELECT
studentid,
firstname,
lastname,
YEAR(enrollmentdate) AS enrollment_year
FROM students;
```

---

# 24. 🔄 PROJECT WORKFLOW

The project follows a simple database development workflow.

1. Create the database.
2. Select the database.
3. Create the Students table.
4. Insert student records.
5. Create the Courses table.
6. Insert course records.
7. Create the Instructors table.
8. Insert instructor records.
9. Create the Enrollments table.
10. Add foreign key constraints.
11. Insert enrollment records.
12. Create the Departments table.
13. Insert department records.
14. Retrieve table information.
15. Perform CRUD operations.
16. Update existing records.
17. Delete test records.
18. Perform JOIN operations.
19. Execute aggregate queries.
20. Implement subqueries.
21. Implement window functions.
22. Analyze the database results.

---

# 25. 🚀 HOW TO RUN THE PROJECT

Follow these steps to execute the project.

### Step 1: Install MySQL

Install MySQL Server on your computer.

### Step 2: Install MySQL Workbench

Open MySQL Workbench and connect to your local database server.

### Step 3: Create a New SQL Tab

Open a new SQL query tab.

### Step 4: Copy the Project Code

Copy the complete SQL project code.

### Step 5: Execute the Code

Run the SQL statements in the correct order.

### Step 6: Verify the Database

Use the following command:

```sql
SHOW DATABASES;
```

### Step 7: Select the Database

```sql
USE university_management_system;
```

### Step 8: Display Tables

```sql
SHOW TABLES;
```

### Step 9: Check Table Records

```sql
SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM instructors;
SELECT * FROM enrollments;
SELECT * FROM departments;
```

### Step 10: Execute Analysis Queries

Run the remaining queries to explore the database and understand the results.

---

# 26. 📌 EXPECTED OUTPUTS

After successfully executing the project, you will have:

- A university management database.
- Five successfully created tables.
- Student records.
- Course records.
- Instructor records.
- Enrollment records.
- Department records.
- Working CRUD operations.
- Related data retrieved through JOINs.
- Aggregate query results.
- Subquery results.
- Window function results.
- Conditional query results.

---

# 27. 🧠 KEY LEARNINGS

Through this project, I gained practical experience in:

- Creating databases using MySQL.
- Creating and managing tables.
- Understanding primary keys.
- Understanding foreign keys.
- Inserting multiple records.
- Updating existing records.
- Deleting database records.
- Retrieving information using SELECT.
- Filtering records using WHERE.
- Combining tables using JOIN.
- Grouping data using GROUP BY.
- Filtering groups using HAVING.
- Using aggregate functions.
- Writing nested SQL queries.
- Implementing window functions.
- Working with date functions.
- Using string functions.
- Applying conditional logic.
- Performing basic database analysis.

---

# 28. ⭐ PROJECT BENEFITS

This project helps demonstrate practical SQL knowledge.

### Database Management

Organizes university information into structured tables.

### Data Retrieval

Makes it easier to retrieve specific records.

### Data Analysis

Provides useful insights through SQL queries.

### Data Relationships

Demonstrates how different tables are connected.

### Practical Learning

Provides hands-on experience with MySQL and relational databases.

---

# 29. 🔮 FUTURE IMPROVEMENTS

The project can be extended with additional features.

Possible improvements include:

- Add a Fees Management table.
- Add an Examination table.
- Add a Student Attendance table.
- Add a Results Management table.
- Add a Library Management table.
- Add additional foreign key constraints.
- Add UNIQUE constraints for email addresses.
- Add NOT NULL constraints where required.
- Create stored procedures.
- Create database views.
- Implement triggers.
- Add user authentication.
- Develop a web-based interface.
- Connect the database with Python.
- Create a Power BI dashboard.

---

# 30. ⚠️ PROJECT LIMITATIONS

This is a basic SQL database project developed for learning purposes.

Some limitations include:

- No graphical user interface.
- No login or authentication system.
- No automated fee management.
- No attendance tracking.
- No examination management.
- No real-time notifications.
- Limited database validation.

These features can be added in future versions.

---

# 31. 📂 PROJECT FILE STRUCTURE

```text
University-Management-System/
│
├── README.md
│
├── university_management_system.sql
│
└── Screenshots/
    ├── database.png
    ├── students_table.png
    ├── courses_table.png
    ├── instructors_table.png
    ├── enrollments_table.png
    └── departments_table.png
```

*Note: Add screenshots and your SQL script to the repository when uploading the project.*

---

# 32. 💻 SQL COMMANDS REFERENCE

| Command | Description |
|---|---|
| CREATE DATABASE | Creates a database |
| USE | Selects a database |
| CREATE TABLE | Creates a table |
| INSERT INTO | Inserts records |
| SELECT | Retrieves records |
| UPDATE | Updates records |
| DELETE | Deletes records |
| ALTER TABLE | Modifies table structure |
| DROP TABLE | Deletes a table |
| DROP DATABASE | Deletes a database |
| SHOW TABLES | Displays tables |
| DESCRIBE | Displays table structure |

---

# 33. 📚 IMPORTANT SQL TOPICS EXPLAINED

### Primary Key

A primary key uniquely identifies each record in a table.

### Foreign Key

A foreign key creates a relationship between two tables.

### WHERE Clause

Filters records based on a specified condition.

### GROUP BY

Groups records with the same values.

### HAVING Clause

Filters grouped records.

### DISTINCT

Returns unique records.

### INNER JOIN

Returns matching records from multiple tables.

### LEFT JOIN

Returns all records from the left table and matching records from the right table.

### Subquery

A query written inside another query.

### Window Function

Performs calculations across related rows while preserving individual records.

### CASE Statement

Applies conditional logic in SQL queries.

---

# 34. 🏁 CONCLUSION

The **University Management System** project demonstrates how MySQL can be used to create and manage a relational database.

It provides practical implementation of database creation, table management, CRUD operations, relationships, JOINs, aggregate functions, subqueries, and window functions.

Working on this project helped strengthen my understanding of SQL and database management concepts.

This project is a step towards developing stronger skills in database management and data analysis.

---

# 35. 👨‍💻 OUTPUT

<img width="537" height="682" alt="left_join" src="https://github.com/user-attachments/assets/aac4b03b-fb0f-403c-a699-37e93dd6efc7" />
<img width="470" height="641" alt="inner_join" src="https://github.com/user-attachments/assets/1e8d6433-a9e9-4830-ab3a-d8573b51ffa7" />
<img width="837" height="287" alt="crud_operations" src="https://github.com/user-attachments/assets/57831077-c1ae-40e0-8856-58556611ece4" />
<img width="482" height="237" alt="all_tables" src="https://github.com/user-attachments/assets/f33b4c49-542b-445c-85bd-573e8ddb8d79" />
<img width="457" height="511" alt="window_function" src="https://github.com/user-attachments/assets/483222ed-3063-4a2b-9d09-cdfe5eb6dfb7" />
<img width="762" height="692" alt="subquery" src="https://github.com/user-attachments/assets/d1715f69-7099-4b47-bcce-6ad69fb11646" />
<img width="722" height="456" alt="students_table" src="https://github.com/user-attachments/assets/15db53e6-8e80-493b-bdef-bae8d72da47d" />

### Connect With Me

- GitHub: Add your GitHub profile URL
- LinkedIn: Add your LinkedIn profile URL

---

## ⭐ SUPPORT

If you find this project useful, consider giving this repository a ⭐ on GitHub.

Your support is appreciated!

---

### THANK YOU FOR VISITING! 🎓

**University Management System | MySQL Database Project**

*Learning SQL. Building Projects. Growing Skills.*
