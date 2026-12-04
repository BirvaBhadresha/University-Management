University Course Management System

Video - https://drive.google.com/file/d/1ryREEHRZbWDbKrg89hXKvZ83wG1y7l86/view?usp=drive_link

Project Overview

The University Course Management System is a SQL-based database project designed to manage university information, including students, courses, instructors, enrollments, and departments.

This project demonstrates different SQL concepts such as CRUD operations, joins, subqueries, aggregate functions, string functions, date functions, window functions, and CASE expressions.

The main purpose of this project is to understand how databases are created, managed, and queried using MySQL.

Objectives

- To create and manage a relational database.
- To perform CRUD operations on all tables.
- To retrieve and filter records using SQL queries.
- To understand different types of JOIN operations.
- To use aggregate functions such as COUNT(), AVG(), and MAX().
- To perform subqueries and advanced SQL operations.
- To understand date and string manipulation functions.
- To use window functions and CASE expressions.

Technologies Used

- Database: MySQL
- Database Tool: MySQL Workbench
- Language: SQL
- Version Control: Git and GitHub

Database Structure

The project contains five main tables:

1. Students

Stores information about university students.

Column Name| Data Type
StudentID| INT (Primary Key)
FirstName| VARCHAR(50)
LastName| VARCHAR(50)
Email| VARCHAR(100)
BirthDate| DATE
EnrollmentDate| DATE

2. Courses

Stores information about courses offered by the university.

Column Name| Data Type
CourseID| INT (Primary Key)
CourseName| VARCHAR(100)
DepartmentID| INT (Foreign Key)
Credits| INT

3. Instructors

Stores information about university instructors.

Column Name| Data Type
InstructorID| INT (Primary Key)
FirstName| VARCHAR(50)
LastName| VARCHAR(50)
Email| VARCHAR(100)
DepartmentID| INT (Foreign Key)
Salary| DECIMAL(10,2)

4. Enrollments

Stores information about students enrolled in different courses.

Column Name| Data Type
EnrollmentID| INT (Primary Key)
StudentID| INT (Foreign Key)
CourseID| INT (Foreign Key)
EnrollmentDate| DATE

5. Departments

Stores information about university departments.

Column Name| Data Type
DepartmentID| INT (Primary Key)
DepartmentName| VARCHAR(100)

SQL Concepts Implemented

This project covers the following SQL concepts:

1. Database Creation
2. Table Creation
3. Primary Keys and Foreign Keys
4. INSERT, SELECT, UPDATE, DELETE
5. WHERE Clause
6. ORDER BY and LIMIT
7. GROUP BY and HAVING
8. Aggregate Functions
9. INNER JOIN
10. LEFT JOIN
11. Subqueries
12. DISTINCT and IN
13. Date Functions (YEAR, CURDATE, DATE_SUB)
14. String Functions (CONCAT)
15. Window Functions (Running Total)
16. CASE Expression

Project Queries

The project includes the following 16 tasks:

1. Perform CRUD operations on all tables.
2. Retrieve students who enrolled after 2022.
3. Retrieve courses offered by the Mathematics department with a limit of 5 courses.
4. Count students enrolled in each course and filter courses having more than 5 students.
5. Find students enrolled in both Introduction to SQL and Data Structures.
6. Find students enrolled in either Introduction to SQL or Data Structures.
7. Calculate the average credits of all courses.
8. Find the maximum instructor salary in the Computer Science department.
9. Count students enrolled in each department.
10. Retrieve students and their corresponding courses using INNER JOIN.
11. Retrieve all students and their corresponding courses using LEFT JOIN.
12. Find students enrolled in courses having more than 10 students using a subquery.
13. Extract the enrollment year using YEAR().
14. Combine instructors' first and last names using CONCAT().
15. Calculate the running total of student enrollments using a window function.
16. Categorize students as Senior or Junior using the CASE expression.

How to Run the Project

Follow these steps to execute the project:

Step 1: Install MySQL Community Server and MySQL Workbench.

Step 2: Open MySQL Workbench and connect to your MySQL server.

Step 3: Create a new SQL query tab.

Step 4: Execute the database creation command.

CREATE DATABASE UniversityDB;
USE UniversityDB;

Step 5: Create all five tables.

Step 6: Insert the sample records into the tables.

Step 7: Execute the CRUD operations.

Step 8: Run all 16 SQL queries individually and check their outputs.

Assumptions

- MySQL is used as the database management system.
- Primary keys uniquely identify each record.
- Foreign keys maintain relationships between tables.
- Instructor salary is added as an additional column because the project requires finding the maximum instructor salary.
- Sample salary values are assumed for demonstration.
- Additional records can be inserted to test queries involving more than 5 or 10 students.
- The Senior and Junior categories are calculated using the current date.

Learning Outcomes

Through this project, I learned:

- How to design and create relational databases.
- How to establish relationships between multiple tables.
- How to insert, update, delete, and retrieve records.
- How to write SQL queries using different conditions.
- How to use joins and subqueries.
- How to apply aggregate and advanced SQL functions.
- How to manage and analyze university-related data.

Conclusion

The University Course Management System provides practical knowledge of SQL and relational database management.

By completing this project, I gained experience in database creation, data manipulation, data retrieval, joins, subqueries, and advanced SQL functions.

This project helped me improve my understanding of MySQL and its practical applications in real-world database management systems.

---

Project Name: University Course Management System

Database: MySQL

Language: SQL
