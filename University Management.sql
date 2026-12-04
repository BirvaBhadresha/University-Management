CREATE DATABASE University;
USE University;

CREATE TABLE Students (
StudentID INT PRIMARY KEY,
FirstName VARCHAR(50),
LastName VARCHAR(50),
Email VARCHAR(100),
BirthDate DATE,
EnrollmentDate date
);

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES 
(1, 'John', 'Doe', 'john.doe@gmail.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@gmail.com', '1999-05-25', '2021-08-01');

CREATE TABLE Departments (
DepartmentID INT PRIMARY KEY,
DepartmentName VARCHAR(100)
);

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES 
(1, 'Computer Science'),
(2, 'Mathematics');

CREATE TABLE Courses (
CourseID INT PRIMARY KEY,
CourseName VARCHAR(50),
DepartmentID INT,
Credits INT,
FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES 
(101, 'Intoduction to SQL', 1, 3),
(102, 'Data Structure', 2, 4);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 65000);

CREATE TABLE Enrollments (
EnrollmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT, 
EnrollmentDate DATE,
FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

UPDATE Students
SET FirstName = 'David'
WHERE StudentID = 1;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 101;

UPDATE Instructors
SET Email = 'alice.john@univ.com'
WHERE InstructorID = 1;

UPDATE Enrollments
SET EnrollmentDate = '2023-01-01'
WHERE EnrollmentID = 1;

UPDATE Departments
SET DepartmentName = 'Computer Engineering'
WHERE DepartmentID = 1;

START TRANSACTION;

DELETE FROM Enrollments
WHERE EnrollmentID = 2;

DELETE FROM Students
WHERE StudentID = 2;

DELETE FROM Courses
WHERE CourseID = 102;

DELETE FROM Instructors
WHERE InstructorID = 2;

DELETE FROM Departments
WHERE DepartmentID = 2;

ROLLBACK;

SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2021;

SELECT CourseName
FROM Courses
JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE DepartmentName = 'Mathematics'
LIMIT 5;

SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

SELECT StudentID
FROM Enrollments
WHERE CourseID IN (101, 102)
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) = 2;

SELECT DISTINCT StudentID
FROM Enrollments
WHERE CourseID IN (101, 102);

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT MAX(Salary) AS MaximumSalary
FROM Instructors
JOIN Departments
ON Instructors.DepartmentID = Departments.DepartmentID
WHERE DepartmentName = 'Computer Science';

SELECT
    D.DepartmentName,
    COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
JOIN Courses C
ON D.DepartmentID = C.DepartmentID
JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentName;

SELECT
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT
    S.FirstName,
    S.LastName,
    C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT *
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT
    FirstName,
    LastName,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT
    CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    COUNT(*) OVER (ORDER BY EnrollmentID) AS RunningTotal
FROM Enrollments;

SELECT
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentCategory
FROM Students;