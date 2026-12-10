DROP TABLE IF EXISTS Employee CASCADE;

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT,
    salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
    hire_date DATE NOT NULL,
    manager_id INT
);

INSERT INTO Employee VALUES
(1, 'Aarav Sharma', 10, 85000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 95000.00, '2020-07-01', 1);

CREATE OR REPLACE FUNCTION get_employee_salary(p_emp_id INT)
RETURNS NUMERIC AS $$
DECLARE
    v_salary Employee.salary%TYPE;
BEGIN
    SELECT salary INTO STRICT v_salary
    FROM Employee
    WHERE emp_id = p_emp_id;

    RETURN v_salary;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE NOTICE 'Employee with ID % does not exist.', p_emp_id;
        RETURN NULL;
END;
$$ LANGUAGE plpgsql;

SELECT get_employee_salary(1) AS valid_employee_salary;
SELECT get_employee_salary(999) AS missing_employee_salary;
