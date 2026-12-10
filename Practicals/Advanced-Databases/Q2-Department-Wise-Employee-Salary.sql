DROP TABLE IF EXISTS Employee CASCADE;
DROP TABLE IF EXISTS Department CASCADE;

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30) NOT NULL,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    dept_id INT REFERENCES Department(dept_id)
);

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Data Analytics'),
(3, 'Administration');

INSERT INTO Employee VALUES
(101, 'Aarav Sharma', 75000.00, 1),
(102, 'Priya Deshmukh', 82000.00, 1),
(103, 'Rohan Kulkarni', 68000.00, 2),
(104, 'Sneha Patil', 91000.00, 2);

CREATE OR REPLACE FUNCTION display_dept_total_salary()
RETURNS VOID AS $$
DECLARE
    dept_cur CURSOR FOR
        SELECT d.dept_name, COALESCE(SUM(e.salary), 0) AS total_salary
        FROM Department d
        LEFT JOIN Employee e ON d.dept_id = e.dept_id
        GROUP BY d.dept_id, d.dept_name
        ORDER BY d.dept_id;
    v_rec RECORD;
BEGIN
    OPEN dept_cur;
    LOOP
        FETCH dept_cur INTO v_rec;
        EXIT WHEN NOT FOUND;
        RAISE NOTICE 'Department: %, Total Salary: %', v_rec.dept_name, v_rec.total_salary;
    END LOOP;
    CLOSE dept_cur;
END;
$$ LANGUAGE plpgsql;

SELECT display_dept_total_salary();
