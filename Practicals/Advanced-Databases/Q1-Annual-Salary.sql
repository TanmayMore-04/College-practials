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

CREATE OR REPLACE FUNCTION calculate_annual_salary(p_emp_id INT)
RETURNS NUMERIC AS $$
DECLARE
    v_monthly_salary Employee.salary%TYPE;
BEGIN
    SELECT salary INTO STRICT v_monthly_salary
    FROM Employee
    WHERE emp_id = p_emp_id;

    RETURN v_monthly_salary * 12;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE EXCEPTION 'Invalid Employee ID: %. Record not found.', p_emp_id;
END;
$$ LANGUAGE plpgsql;

SELECT calculate_annual_salary(1) AS annual_salary_emp_1;
