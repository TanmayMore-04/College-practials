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

CREATE OR REPLACE FUNCTION display_employees_by_dept(p_dept_id INT)
RETURNS VOID AS $$
DECLARE
    emp_cur CURSOR (c_dept_id INT) FOR
        SELECT emp_id, emp_name, salary
        FROM Employee
        WHERE dept_id = c_dept_id
        ORDER BY emp_id;
    v_emp RECORD;
    v_found BOOLEAN := FALSE;
BEGIN
    OPEN emp_cur(p_dept_id);
    LOOP
        FETCH emp_cur INTO v_emp;
        EXIT WHEN NOT FOUND;
        v_found := TRUE;
        RAISE NOTICE 'Emp ID: %, Name: %, Salary: %', v_emp.emp_id, v_emp.emp_name, v_emp.salary;
    END LOOP;
    CLOSE emp_cur;

    IF NOT v_found THEN
        RAISE NOTICE 'No employees found for Department ID %.', p_dept_id;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT display_employees_by_dept(1);
SELECT display_employees_by_dept(3);
