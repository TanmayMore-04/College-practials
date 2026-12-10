DROP TABLE IF EXISTS Project CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE Project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(60) NOT NULL,
    dept_id INT REFERENCES Department(dept_id),
    budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0)
);

INSERT INTO Department VALUES
(10, 'Engineering', 'Pune'),
(20, 'Data Science', 'Mumbai'),
(30, 'Human Resources', 'Pune'),
(40, 'Marketing', 'Bengaluru');

INSERT INTO Project VALUES
(101, 'Cloud Migration', 10, 500000.00),
(102, 'AI Analytics Platform', 20, 750000.00),
(103, 'HR Portal Revamp', 30, 200000.00);

SELECT dept_id, dept_name
FROM Department
WHERE dept_id IN (SELECT DISTINCT dept_id FROM Project WHERE dept_id IS NOT NULL)
ORDER BY dept_id;
