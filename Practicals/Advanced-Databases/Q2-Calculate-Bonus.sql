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
(1, 'Aarav Sharma', 10, 80000.00, '2021-03-15', NULL),
(2, 'Priya Deshmukh', 10, 95000.00, '2020-07-01', 1);

CREATE OR REPLACE FUNCTION calculate_bonus(p_emp_id INT, p_bonus_percent NUMERIC)
RETURNS NUMERIC AS $$
DECLARE
    v_salary Employee.salary%TYPE;
BEGIN
    IF p_bonus_percent < 0 THEN
        RAISE EXCEPTION 'Bonus percentage cannot be negative: %', p_bonus_percent;
    END IF;

    SELECT salary INTO STRICT v_salary
    FROM Employee
    WHERE emp_id = p_emp_id;

    RETURN ROUND((v_salary * p_bonus_percent) / 100.0, 2);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE EXCEPTION 'Employee with ID % not found.', p_emp_id;
END;
$$ LANGUAGE plpgsql;

SELECT calculate_bonus(1, 10) AS bonus_amount;
SELECT calculate_bonus(2, 15.5) AS bonus_amount_2;
