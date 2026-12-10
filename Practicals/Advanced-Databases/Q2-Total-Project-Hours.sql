DROP TABLE IF EXISTS Employee_Project CASCADE;
DROP TABLE IF EXISTS Project CASCADE;
DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    hire_date DATE NOT NULL,
    manager_id INT
);

CREATE TABLE Project (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(60) NOT NULL,
    dept_id INT,
    budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0)
);

CREATE TABLE Employee_Project (
    emp_id INT REFERENCES Employee(emp_id),
    project_id INT REFERENCES Project(project_id),
    hours_worked NUMERIC(6, 2) NOT NULL CHECK (hours_worked >= 0),
    PRIMARY KEY (emp_id, project_id)
);

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 10, 85000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 95000.00, '2020-07-01', 1);

INSERT INTO Project VALUES
(101, 'Cloud Migration', 10, 500000.00),
(102, 'AI Analytics', 10, 600000.00);

INSERT INTO Employee_Project VALUES
(1, 101, 45.5),
(1, 102, 30.0);

CREATE OR REPLACE FUNCTION total_project_hours(p_emp_id INT)
RETURNS NUMERIC AS $$
DECLARE
    v_total_hours NUMERIC;
BEGIN
    SELECT COALESCE(SUM(hours_worked), 0)
    INTO v_total_hours
    FROM Employee_Project
    WHERE emp_id = p_emp_id;

    RETURN v_total_hours;
END;
$$ LANGUAGE plpgsql;

SELECT total_project_hours(1) AS emp_1_hours;
SELECT total_project_hours(2) AS emp_2_hours_no_projects;
