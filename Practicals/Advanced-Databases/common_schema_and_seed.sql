DROP TABLE IF EXISTS Enrollment CASCADE;
DROP TABLE IF EXISTS Course CASCADE;
DROP TABLE IF EXISTS Student CASCADE;
DROP TABLE IF EXISTS Employee_Project CASCADE;
DROP TABLE IF EXISTS Project CASCADE;
DROP TABLE IF EXISTS Employee CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT REFERENCES Department(dept_id),
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    hire_date DATE NOT NULL,
    manager_id INT REFERENCES Employee(emp_id)
);

CREATE TABLE Project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(60) NOT NULL,
    dept_id INT REFERENCES Department(dept_id),
    budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0)
);

CREATE TABLE Employee_Project (
    emp_id INT REFERENCES Employee(emp_id),
    project_id INT REFERENCES Project(project_id),
    hours_worked NUMERIC(6, 2) NOT NULL CHECK (hours_worked >= 0),
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    marks NUMERIC(5, 2) NOT NULL CHECK (marks >= 0 AND marks <= 100)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(60) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0)
);

CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    semester INT NOT NULL CHECK (semester > 0),
    grade VARCHAR(5),
    PRIMARY KEY (student_id, course_id, semester)
);

INSERT INTO Department VALUES
(10, 'Engineering', 'Pune'),
(20, 'Data Science', 'Mumbai'),
(30, 'Human Resources', 'Pune'),
(40, 'Marketing', 'Bengaluru');

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 10, 85000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 95000.00, '2020-07-01', 1),
(3, 'Rohan Kulkarni', 20, 72000.00, '2022-01-10', NULL),
(4, 'Sneha Patil', 20, 110000.00, '2019-11-20', 3),
(5, 'Vikram Joshi', 10, 65000.00, '2023-05-05', 1),
(6, 'Neha Verma', 30, 58000.00, '2022-09-12', NULL);

INSERT INTO Project VALUES
(101, 'Cloud Migration', 10, 500000.00),
(102, 'AI Analytics Platform', 20, 750000.00),
(103, 'HR Portal Revamp', 30, 200000.00);

INSERT INTO Employee_Project VALUES
(1, 101, 120.5),
(2, 101, 140.0),
(3, 102, 110.0),
(4, 102, 160.0),
(5, 101, 80.0);

INSERT INTO Student VALUES
(1, 'Tanmay More', 'Computer Applications', 86.50),
(2, 'Aditi Rao', 'Computer Science', 74.00),
(3, 'Karan Mehta', 'Computer Applications', 42.00);

INSERT INTO Course VALUES
(201, 'Web Technology', 4),
(202, 'Advanced DBMS', 4),
(203, 'Research Methodology', 2);

INSERT INTO Enrollment VALUES
(1, 201, 1, 'A'),
(1, 202, 1, 'A'),
(2, 201, 1, 'B'),
(3, 203, 1, 'F');
