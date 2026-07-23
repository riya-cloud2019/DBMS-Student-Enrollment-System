-- ============================================
-- Student Enrollment Management System
-- Transaction + Savepoint + Rollback
-- ============================================

-- Create Database
CREATE DATABASE StudentDB;
USE StudentDB;

-- ============================================
-- Create Students Table
-- ============================================
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department VARCHAR(50)
);

-- ============================================
-- Create Courses Table
-- ============================================
CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Title VARCHAR(100),
    Credits INT
);

-- ============================================
-- Create Enrollments Table
-- ============================================
CREATE TABLE Enrollments (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Grade CHAR(2),
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

-- ============================================
-- Insert Sample Data into Students
-- ============================================
INSERT INTO Students VALUES
(101,'Riya','CSE'),
(102,'Aman','ECE'),
(103,'Priya','IT'),
(104,'Aryan','CSE'),
(105,'Neha','Mechanical'),
(106,'Karan','Electrical'),
(107,'Simran','MBA'),
(108,'Arjun','Civil');

-- ============================================
-- Insert Sample Data into Courses
-- ============================================
INSERT INTO Courses VALUES
(201,'Database Management System',4),
(202,'Operating System',3),
(203,'Computer Networks',4),
(204,'Data Structures',4),
(205,'Software Engineering',3),
(206,'Artificial Intelligence',4),
(207,'Machine Learning',4),
(208,'Computer Organization',3);

-- ============================================
-- Begin Transaction
-- ============================================
START TRANSACTION;

-- Step 1: Insert One Valid Enrollment
INSERT INTO Enrollments
VALUES (1,101,201,'A');

-- Step 2: Create Savepoint
SAVEPOINT SP1;

-- Step 3: Insert Invalid Enrollment
-- Student_ID 999 does not exist
INSERT INTO Enrollments
VALUES (2,999,202,'B');

-- Step 4: Rollback to Savepoint
ROLLBACK TO SP1;

-- Step 5: Commit Valid Data
COMMIT;

-- ============================================
-- Display Final Result
-- ============================================
SELECT
    s.Student_Name,
    c.Course_Title,
    e.Grade
FROM Students s
INNER JOIN Enrollments e
ON s.Student_ID = e.Student_ID
INNER JOIN Courses c
ON e.Course_ID = c.Course_ID;

-- Display Students Table
-- ============================================
SELECT * FROM Students;

-- ============================================
-- Display Courses Table
-- ============================================
SELECT * FROM Courses;

-- ============================================
-- Display Enrollments Table
-- ============================================
SELECT * FROM Enrollments;