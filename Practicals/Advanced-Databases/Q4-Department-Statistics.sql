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
    manager_id INT
);

INSERT INTO Department VALUES
(10, 'Engineering', 'Pune'),
(20, 'Data Science', 'Mumbai'),
(30, 'HR', 'Pune');

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 10, 80000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 100000.00, '2020-07-01', 1),
(3, 'Rohan Kulkarni', 20, 72000.00, '2022-01-10', NULL);

CREATE OR REPLACE FUNCTION department_statistics(p_dept_id INT)
RETURNS TABLE (
    employee_count INT,
    average_salary NUMERIC(10, 2)
) AS $$
DECLARE
    v_exists BOOLEAN;
BEGIN
    SELECT EXISTS(SELECT 1 FROM Department WHERE dept_id = p_dept_id) INTO v_exists;

    IF NOT v_exists THEN
        RAISE EXCEPTION 'Department with ID % does not exist.', p_dept_id;
    END IF;

    RETURN QUERY
    SELECT COUNT(e.emp_id)::INT, COALESCE(ROUND(AVG(e.salary), 2), 0.00)
    FROM Employee e
    WHERE e.dept_id = p_dept_id;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM department_statistics(10);
SELECT * FROM department_statistics(30);
