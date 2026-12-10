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

INSERT INTO Department VALUES
(10, 'Engineering', 'Pune'),
(20, 'Data Science', 'Mumbai'),
(30, 'HR', 'Pune');

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 10, 85000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 95000.00, '2020-07-01', 1),
(3, 'Rohan Kulkarni', 20, 72000.00, '2022-01-10', NULL),
(4, 'Sneha Patil', 20, 110000.00, '2019-11-20', 3),
(5, 'Vikram Joshi', 10, 65000.00, '2023-05-05', 1),
(6, 'Neha Verma', 30, 58000.00, '2022-09-12', NULL);

SELECT e.emp_id, e.emp_name, e.dept_id, e.salary
FROM Employee e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM Employee e2
    WHERE e2.dept_id = e.dept_id
)
ORDER BY e.dept_id;
